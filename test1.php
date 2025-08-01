<?php
include("header.php");
$cat_dish = '';
$cat_dish_arr = array();
$type = '';
$search_str = '';
$min_price = '';
$max_price = '';

if (isset($_GET['cat_dish'])) {
    $cat_dish = get_safe_value($_GET['cat_dish']);
    $cat_dish_arr = array_filter(explode(':', $cat_dish));
    $cat_dish_str = implode(",", $cat_dish_arr);
}

if (isset($_GET['type'])) {
    $type = get_safe_value($_GET['type']);
}

if (isset($_GET['search_str'])) {
    $search_str = get_safe_value($_GET['search_str']);
}

if (isset($_GET['min_price'])) {
    $min_price = get_safe_value($_GET['min_price']);
}

if (isset($_GET['max_price'])) {
    $max_price = get_safe_value($_GET['max_price']);
}

$arrType = array("Khans-Kitchen", "Cafe-e-Neptune", "CP-Five-Star", "Brew-Cafe");
?>

<div class="breadcrumb-area gray-bg">
    <div class="container">
        <div class="breadcrumb-content">
            <ul>
                <li><a href="shop.php">Shop</a></li>
            </ul>
        </div>
    </div>
</div>
<?php
if ($website_close == 1) {
    echo '<div style="text-align: center;margin-top: 50px;"><h3>';
    echo $website_close_msg;
    echo '</h3></div>';
}
?>
<div class="shop-page-area pt-100 pb-100">
    <div class="container">
        <div class="row flex-row-reverse">
            <div class="col-lg-9">
                <div class="shop-topbar-wrapper">
                    <div class="product-sorting-wrapper ">
                        <div class="product-show shorting-style search_box_main">
                            <input type="textbox" id="search" value="<?php echo $search_str ?>" placeholder="Enter Your Desired Food Item" style="width: 50%; padding: 10px; border-radius: 5px; border: 1px solid #ccc;">
                            <button type="button" style="background-color: #dc3545; color: white; padding: 10px 20px; margin-left: 10px; border: none; border-radius: 5px;" value="Search" onclick="setSearch()">Search Food</button>
                        </div>
                        <div class="">
                            <?php
                            foreach ($arrType as $list) {
                                $type_radio_selected = '';
                                if ($list == $type) {
                                    $type_radio_selected = "checked='checked'";
                                }
                                ?>
                                <?php echo strtoupper($list) ?> <input type="radio" class="dish_radio" <?php echo $type_radio_selected ?> name="type" value="<?php echo $list ?>" onclick="setFoodType('<?php echo $list ?>')" />&nbsp;
                                <?php
                            }
                            ?>
                        </div>
                    </div>
                    <div class="product-sorting-wrapper">
                        <div class="price-range">
                            <label for="price_range">Price Range:</label>
                            <input type="number" id="min_price" placeholder="Min" value="<?php echo $min_price ?>" style="width: 80px; padding: 5px; margin-right: 10px;">
                            <input type="number" id="max_price" placeholder="Max" value="<?php echo $max_price ?>" style="width: 80px; padding: 5px;">
                            <button type="button" style="background-color: #dc3545; color: white; padding: 5px 10px; margin-left: 10px; border: none; border-radius: 5px;" onclick="setPriceFilter()">Apply</button>
                        </div>
                    </div>
                </div>
                <?php
                $cat_id = 0;
                $product_sql = "SELECT dish.*, dish_details.price FROM dish JOIN dish_details ON dish.id = dish_details.dish_id WHERE dish.status = 1";
                if ($cat_dish != '') {
                    $product_sql .= " AND dish.category_id in ($cat_dish_str) ";
                }
                if ($type != '' && $type != 'both') {
                    $product_sql .= " AND dish.type ='$type' ";
                }
                if ($search_str != '') {
                    $product_sql .= " AND (dish.dish like '%$search_str%' OR dish.dish_detail like '%$search_str%') ";
                }
                if ($min_price != '' && $max_price != '') {
                    $product_sql .= " AND dish_details.price BETWEEN $min_price AND $max_price";
                }
                $product_sql .= " ORDER BY dish.dish DESC";
                $product_res = mysqli_query($con, $product_sql);
                $product_count = mysqli_num_rows($product_res);
                ?>
                <div class="grid-list-product-wrapper">
                    <div class="product-grid product-view pb-20">
                        <?php if ($product_count > 0) { ?>
                            <div class="row">
                                <?php while ($product_row = mysqli_fetch_assoc($product_res)) { ?>
                                    <div class="product-width col-xl-4 col-lg-4 col-md-4 col-sm-6 col-12 mb-30">
                                        <div class="card" style="width: 18rem;">
                                            <img src="<?php echo SITE_DISH_IMAGE . $product_row['image']; ?>" class="card-img-top" alt="Product Image">
                                            <div class="card-body">
                                                <h5 class="card-title">
                                                    <?php echo $product_row['dish']; ?>
                                                </h5>
                                                <div class="product-price-wrapper">
                                                    <?php
                                                    $dish_attr_res = mysqli_query($con, "SELECT * FROM dish_details WHERE status='1' AND dish_id='" . $product_row['id'] . "' ORDER BY price ASC");
                                                    while ($dish_attr_row = mysqli_fetch_assoc($dish_attr_res)) {
                                                        if ($website_close == 0) {
                                                            echo "<input type='radio' class='dish_radio' name='radio_" . $product_row['id'] . "' id='radio_" . $dish_attr_row['id'] . "' value='" . $dish_attr_row['id'] . "' />";
                                                        }
                                                        echo $dish_attr_row['attribute'];
                                                        echo "&nbsp;<span class='price'>(" . $dish_attr_row['price'] . ")</span>";
                                                        $added_msg = "";
                                                        if (array_key_exists($dish_attr_row['id'], $cartArr)) {
                                                            $added_qty = getUserFullCart($dish_attr_row['id']);
                                                            $added_msg = "(Added - $added_qty)";
                                                        }
                                                        echo " <span class='cart_already_added' id='shop_added_msg_" . $dish_attr_row['id'] . "'>" . $added_msg . "</span>";
                                                        echo "<br/>";
                                                    }
                                                    ?>
                                                </div>
                                                <?php if ($website_close == 0) { ?>
                                                    <select class="form-select mt-2" id="qty<?php echo $product_row['id']; ?>">
                                                        <option value="0">Qty</option>
                                                        <?php for ($i = 1; $i <= 20; $i++) {
                                                            echo "<option>$i</option>";
                                                        } ?>
                                                    </select>
                                                    <button class="btn btn-primary mt-2" onclick="add_to_cart('<?php echo $product_row['id']; ?>', 'add')">
                                                        Add to Cart
                                                    </button>
                                                <?php } else { ?>
                                                    <strong><?php echo $website_close_msg; ?></strong>
                                                <?php } ?>
                                            </div>
                                        </div>
                                    </div>
                                <?php } ?>
                            </div>
                        <?php } else { ?>
                            <p>No dish found.</p>
                        <?php } ?>
                    </div>
                </div>
            </div>
            <?php
            $cat_res = mysqli_query($con, "SELECT * FROM category WHERE status=1 ORDER BY order_number DESC");
            ?>
            <div class="col-lg-3">
                <div class="shop-sidebar-wrapper gray-bg-7 shop-sidebar-mrg">
                    <div class="shop-widget">
                        <h4 class="shop-sidebar-title">Shop By Categories</h4>
                        <div class="shop-catigory">
                            <ul id="faq" class="category_list">
                                <li><a href="<?php echo FRONT_SITE_PATH ?>shop"><u>clear</u></a></li>
                                <?php
                                while ($cat_row = mysqli_fetch_assoc($cat_res)) {
                                    $class = "selected";
                                    if ($cat_id == $cat_row['id']) {
                                        $class = "active";
                                    }
                                    $is_checked = '';
                                    if (in_array($cat_row['id'], $cat_dish_arr)) {
                                        $is_checked = "checked='checked'";
                                    }
                                    echo "<li> <input $is_checked onclick=set_checkbox('" . $cat_row['id'] . "') type='checkbox' class='cat_checkbox' name='cat_arr[]' value='" . $cat_row['id'] . "'/>" . $cat_row['category'] . "</li>";
                                }
                                ?>
                            </ul>
                        </div>
                    </div>
                    <div class="shop-widget">
                        <h4 class="shop-sidebar-title">Shop By Price</h4>
                        <div class="shop-catigory">
                            <ul id="faq" class="category_list">
                                <li>
                                    <label for="min_price">Min Price:</label>
                                    <input type="number" id="min_price" name="min_price" value="<?php echo $min_price ?>" style="width: 100%; padding: 5px; margin-bottom: 10px;">
                                </li>
                                <li>
                                    <label for="max_price">Max Price:</label>
                                    <input type="number" id="max_price" name="max_price" value="<?php echo $max_price ?>" style="width: 100%; padding: 5px; margin-bottom: 10px;">
                                </li>
                                <li>
                                    <button type="button" style="background-color: #dc3545; color: white; padding: 5px 10px; margin-left: 10px; border: none; border-radius: 5px;" onclick="setPriceFilter()">Apply</button>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<form method="get" id="frmCatDish">
    <input type="hidden" name="cat_dish" id="cat_dish" value='<?php echo $cat_dish ?>'/>
    <input type="hidden" name="type" id="type" value='<?php echo $type ?>'/>
    <input type="hidden" name="search_str" id="search_str" value='<?php echo $search_str ?>'/>
    <input type="hidden" name="min_price" id="min_price_hidden" value='<?php echo $min_price ?>'/>
    <input type="hidden" name="max_price" id="max_price_hidden" value='<?php echo $max_price ?>'/>
</form>

<script>
function setPriceFilter() {
    var min_price = document.getElementById('min_price').value;
    var max_price = document.getElementById('max_price').value;
    document.getElementById('min_price_hidden').value = min_price;
    document.getElementById('max_price_hidden').value = max_price;
    document.getElementById('frmCatDish').submit();
}
</script>

<?php
include("footer.php");
?>
