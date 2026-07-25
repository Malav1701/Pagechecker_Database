-- Seeding PageChecker Database Reference Data
USE `PageChecker`;

SET FOREIGN_KEY_CHECKS=0;

-- 1. Seeding 08_Category_Definition
TRUNCATE TABLE `08_Category_Definition`;
INSERT INTO `08_Category_Definition` (`category_id`, `category_name`, `description`, `default_weight`) VALUES
('CAT001', 'Performance', 'Load speed and runtime responsiveness of the page.', 25.00),
('CAT002', 'Accessibility', 'How usable the page is for people with disabilities.', 25.00),
('CAT003', 'Best Practices', 'Adherence to modern web development standards.', 25.00),
('CAT004', 'SEO', 'How well the page is optimized for search engines.', 25.00);

-- 2. Seeding 12_Units
TRUNCATE TABLE `12_Units`;
INSERT INTO `12_Units` (`unit_id`, `unit_name`, `symbol`, `description`) VALUES
('U001', 'Millisecond', 'ms', 'Used for timing metrics such as load and paint times.'),
('U002', 'Second', 's', 'Used for longer-duration timing metrics.'),
('U003', 'Percentage', '%', 'Used for ratio-based metrics.'),
('U004', 'Score', 'score', 'Normalized 0-100 scoring scale.'),
('U005', 'Count', 'count', 'Count of items or occurrences.'),
('U006', 'Ratio', 'ratio', 'Proportional relation between two values.'),
('U007', 'Characters', 'chars', 'Length of text in characters.'),
('U008', 'Boolean', 'bool', 'Yes/No binary value.');

-- 3. Seeding 13_Device_Type
TRUNCATE TABLE `13_Device_Type`;
INSERT INTO `13_Device_Type` (`device_id`, `device_name`, `description`) VALUES
('DEV001', 'Mobile', 'Emulated mobile viewport with network/CPU throttling.'),
('DEV002', 'Desktop', 'Emulated desktop viewport, no throttling.');

-- 4. Seeding 14_Audit_Status
TRUNCATE TABLE `14_Audit_Status`;
INSERT INTO `14_Audit_Status` (`status_id`, `status_name`, `description`) VALUES
('STA001', 'Pending', 'Audit has been queued but not yet started.'),
('STA002', 'Running', 'Audit is currently executing.'),
('STA003', 'Completed', 'Audit finished successfully.'),
('STA004', 'Failed', 'Audit could not be completed due to an error.');

-- 5. Seeding 09_Metric_Definition (Sub-Factors)
TRUNCATE TABLE `09_Metric_Definition`;
INSERT INTO `09_Metric_Definition` (`metric_id`, `category_id`, `metric_name`, `unit_id`, `default_weight`, `description`) VALUES
(1, 'CAT001', 'Largest Contentful Paint (LCP)', 'U004', 25.00, 'Sub-factor Largest Contentful Paint (LCP)'),
(2, 'CAT001', 'Total Blocking Time (TBT)', 'U004', 30.00, 'Sub-factor Total Blocking Time (TBT)'),
(3, 'CAT001', 'Cumulative Layout Shift (CLS)', 'U004', 25.00, 'Sub-factor Cumulative Layout Shift (CLS)'),
(4, 'CAT001', 'First Contentful Paint (FCP)', 'U004', 10.00, 'Sub-factor First Contentful Paint (FCP)'),
(5, 'CAT001', 'Speed Index', 'U004', 10.00, 'Sub-factor Speed Index'),
(6, 'CAT002', 'Color Contrast', 'U004', 20.00, 'Sub-factor Color Contrast'),
(7, 'CAT002', 'Image Alt Text', 'U004', 20.00, 'Sub-factor Image Alt Text'),
(8, 'CAT002', 'Form Labels', 'U004', 15.00, 'Sub-factor Form Labels'),
(9, 'CAT002', 'Keyboard Navigation', 'U004', 15.00, 'Sub-factor Keyboard Navigation'),
(10, 'CAT002', 'ARIA Attributes', 'U004', 15.00, 'Sub-factor ARIA Attributes'),
(11, 'CAT002', 'Heading Structure', 'U004', 15.00, 'Sub-factor Heading Structure'),
(12, 'CAT003', 'HTTPS Security', 'U004', 25.00, 'Sub-factor HTTPS Security'),
(13, 'CAT003', 'JavaScript Errors', 'U004', 20.00, 'Sub-factor JavaScript Errors'),
(14, 'CAT003', 'Console Errors', 'U004', 15.00, 'Sub-factor Console Errors'),
(15, 'CAT003', 'Deprecated APIs', 'U004', 15.00, 'Sub-factor Deprecated APIs'),
(16, 'CAT003', 'Third-Party Libraries', 'U004', 15.00, 'Sub-factor Third-Party Libraries'),
(17, 'CAT003', 'Image Optimization', 'U004', 10.00, 'Sub-factor Image Optimization'),
(18, 'CAT004', 'Meta Title', 'U004', 25.00, 'Sub-factor Meta Title'),
(19, 'CAT004', 'Meta Description', 'U004', 20.00, 'Sub-factor Meta Description'),
(20, 'CAT004', 'Heading Structure', 'U004', 20.00, 'Sub-factor Heading Structure'),
(21, 'CAT004', 'Robots.txt', 'U004', 15.00, 'Sub-factor Robots.txt'),
(22, 'CAT004', 'Sitemap.xml', 'U004', 10.00, 'Sub-factor Sitemap.xml'),
(23, 'CAT004', 'Mobile Friendliness', 'U004', 10.00, 'Sub-factor Mobile Friendliness');

-- 6. Seeding 10_Factor_Definition (Detail Factors)
TRUNCATE TABLE `10_Factor_Definition`;
INSERT INTO `10_Factor_Definition` (`factor_id`, `metric_id`, `factor_name`, `unit_id`, `formula_type`, `threshold_value`, `good_range`, `description`) VALUES
(1, 1, 'Time to First Byte', 'U001', 'Lower', 200.00, '< 200 ms', 'Detail factor Time to First Byte'),
(2, 1, 'HTML Download Time', 'U001', 'Lower', 300.00, '< 300 ms', 'Detail factor HTML Download Time'),
(3, 1, 'CSS Blocking Time', 'U001', 'Lower', 200.00, '< 200 ms', 'Detail factor CSS Blocking Time'),
(4, 1, 'Largest Image Download', 'U001', 'Lower', 500.00, '< 500 ms', 'Detail factor Largest Image Download'),
(5, 1, 'Largest Element Render', 'U001', 'Lower', 300.00, '< 300 ms', 'Detail factor Largest Element Render'),
(6, 1, 'Font Loading Time', 'U001', 'Lower', 100.00, '< 100 ms', 'Detail factor Font Loading Time'),
(7, 2, 'JavaScript Execution Time', 'U001', 'Lower', 200.00, '< 200 ms', 'Detail factor JavaScript Execution Time'),
(8, 2, 'Long Tasks', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Long Tasks'),
(9, 2, 'Main Thread Blocking', 'U001', 'Lower', 200.00, '< 200 ms', 'Detail factor Main Thread Blocking'),
(10, 2, 'Third-Party Script Time', 'U001', 'Lower', 100.00, '< 100 ms', 'Detail factor Third-Party Script Time'),
(11, 2, 'DOM Processing Time', 'U001', 'Lower', 100.00, '< 100 ms', 'Detail factor DOM Processing Time'),
(12, 3, 'Images Without Dimensions', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Images Without Dimensions'),
(13, 3, 'Ads Causing Shift', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Ads Causing Shift'),
(14, 3, 'Dynamic Content Shifts', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Dynamic Content Shifts'),
(15, 3, 'Font Swap Events', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Font Swap Events'),
(16, 3, 'Layout Shift Events', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Layout Shift Events'),
(17, 4, 'DNS Lookup', 'U001', 'Lower', 50.00, '< 50 ms', 'Detail factor DNS Lookup'),
(18, 4, 'TCP Connection', 'U001', 'Lower', 100.00, '< 100 ms', 'Detail factor TCP Connection'),
(19, 4, 'SSL Handshake', 'U001', 'Lower', 100.00, '< 100 ms', 'Detail factor SSL Handshake'),
(20, 4, 'Time to First Byte', 'U001', 'Lower', 200.00, '< 200 ms', 'Detail factor Time to First Byte'),
(21, 4, 'CSS Blocking', 'U001', 'Lower', 200.00, '< 200 ms', 'Detail factor CSS Blocking'),
(22, 4, 'First Paint Render', 'U001', 'Lower', 500.00, '< 500 ms', 'Detail factor First Paint Render'),
(23, 5, 'Above-Fold Image Load', 'U001', 'Lower', 800.00, '< 800 ms', 'Detail factor Above-Fold Image Load'),
(24, 5, 'CSS Render Time', 'U001', 'Lower', 200.00, '< 200 ms', 'Detail factor CSS Render Time'),
(25, 5, 'JavaScript Render Time', 'U001', 'Lower', 300.00, '< 300 ms', 'Detail factor JavaScript Render Time'),
(26, 5, 'DOM Render Time', 'U001', 'Lower', 200.00, '< 200 ms', 'Detail factor DOM Render Time'),
(27, 5, 'Visual Completion', 'U001', 'Lower', 2000.00, '< 2000 ms', 'Detail factor Visual Completion'),
(28, 6, 'Contrast Ratio', 'U006', 'Higher', 4.50, '>= 4.5:1', 'Detail factor Contrast Ratio'),
(29, 6, 'Low Contrast Text', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Low Contrast Text'),
(30, 6, 'Low Contrast Buttons', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Low Contrast Buttons'),
(31, 6, 'Low Contrast Links', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Low Contrast Links'),
(32, 7, 'Missing Alt Text', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Missing Alt Text'),
(33, 7, 'Empty Alt Attributes', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Empty Alt Attributes'),
(34, 7, 'Decorative Images Tagged', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Decorative Images Tagged'),
(35, 7, 'Total Images Scanned', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Total Images Scanned'),
(36, 8, 'Missing Labels', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Missing Labels'),
(37, 8, 'Placeholder-Only Inputs', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Placeholder-Only Inputs'),
(38, 8, 'Required Fields', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Required Fields'),
(39, 8, 'Total Inputs Scanned', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Total Inputs Scanned'),
(40, 9, 'Keyboard Traps', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Keyboard Traps'),
(41, 9, 'Missing Focus Indicators', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Missing Focus Indicators'),
(42, 9, 'Tab Order Errors', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Tab Order Errors'),
(43, 9, 'Focusable Elements', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Focusable Elements'),
(44, 10, 'Missing ARIA Labels', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Missing ARIA Labels'),
(45, 10, 'Invalid ARIA Roles', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Invalid ARIA Roles'),
(46, 10, 'Missing Descriptions', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Missing Descriptions'),
(47, 10, 'Landmark Errors', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Landmark Errors'),
(48, 11, 'Missing Headings', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Missing Headings'),
(49, 11, 'Incorrect Heading Order', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Incorrect Heading Order'),
(50, 11, 'H1 Count', 'U005', 'Reference', NULL, 'n/a', 'Detail factor H1 Count'),
(51, 11, 'H2 Count', 'U005', 'Reference', NULL, 'n/a', 'Detail factor H2 Count'),
(52, 12, 'Mixed Content Warnings', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Mixed Content Warnings'),
(53, 12, 'HTTPS Enabled', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor HTTPS Enabled'),
(54, 12, 'SSL Certificate Valid', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor SSL Certificate Valid'),
(55, 12, 'Secure Cookies', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Secure Cookies'),
(56, 13, 'Runtime Errors', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Runtime Errors'),
(57, 13, 'Syntax Errors', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Syntax Errors'),
(58, 13, 'Promise Rejections', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Promise Rejections'),
(59, 13, 'Failed Resource Loads', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Failed Resource Loads'),
(60, 14, 'Console Errors', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Console Errors'),
(61, 14, 'Console Warnings', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Console Warnings'),
(62, 14, 'Failed Network Requests', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Failed Network Requests'),
(63, 14, 'Missing Resources', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Missing Resources'),
(64, 15, 'Deprecated JS APIs', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Deprecated JS APIs'),
(65, 15, 'Deprecated HTML Tags', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Deprecated HTML Tags'),
(66, 15, 'Deprecated CSS Properties', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Deprecated CSS Properties'),
(67, 15, 'Vendor-Prefixed Code', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Vendor-Prefixed Code'),
(68, 16, 'Outdated Libraries', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Outdated Libraries'),
(69, 16, 'Vulnerable Libraries', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Vulnerable Libraries'),
(70, 16, 'Total Libraries Detected', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Total Libraries Detected'),
(71, 16, 'CDN-Hosted Libraries', 'U005', 'Reference', NULL, 'n/a', 'Detail factor CDN-Hosted Libraries'),
(72, 17, 'Oversized Images', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Oversized Images'),
(73, 17, 'WebP/AVIF Images Used', 'U005', 'Reference', NULL, 'n/a', 'Detail factor WebP/AVIF Images Used'),
(74, 17, 'Lazy-Loaded Images', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Lazy-Loaded Images'),
(75, 17, 'Compressed Images', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Compressed Images'),
(76, 18, 'Title Length', 'U007', 'Lower', 60.00, '< 60 chars', 'Detail factor Title Length'),
(77, 18, 'Title Exists', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Title Exists'),
(78, 18, 'Duplicate Title', 'U008', 'BooleanInverse', NULL, 'Should be No', 'Detail factor Duplicate Title'),
(79, 18, 'Keyword Present in Title', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Keyword Present in Title'),
(80, 19, 'Description Length', 'U007', 'Lower', 160.00, '< 160 chars', 'Detail factor Description Length'),
(81, 19, 'Description Exists', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Description Exists'),
(82, 19, 'Duplicate Description', 'U008', 'BooleanInverse', NULL, 'Should be No', 'Detail factor Duplicate Description'),
(83, 19, 'Keyword Present in Description', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Keyword Present in Description'),
(84, 20, 'Missing H1', 'U008', 'BooleanInverse', NULL, 'Should be No', 'Detail factor Missing H1'),
(85, 20, 'H1 Count', 'U005', 'Reference', NULL, 'n/a', 'Detail factor H1 Count'),
(86, 20, 'H2 Count', 'U005', 'Reference', NULL, 'n/a', 'Detail factor H2 Count'),
(87, 20, 'H3 Count', 'U005', 'Reference', NULL, 'n/a', 'Detail factor H3 Count'),
(88, 21, 'Robots.txt Exists', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Robots.txt Exists'),
(89, 21, 'Crawling Allowed', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Crawling Allowed'),
(90, 21, 'Sitemap Referenced in Robots.txt', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Sitemap Referenced in Robots.txt'),
(91, 21, 'Disallow Rules', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Disallow Rules'),
(92, 22, 'Sitemap Exists', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Sitemap Exists'),
(93, 22, 'Valid XML Format', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Valid XML Format'),
(94, 22, 'Total URLs Listed', 'U005', 'Reference', NULL, 'n/a', 'Detail factor Total URLs Listed'),
(95, 22, 'Recently Updated (< 30 days)', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Recently Updated (< 30 days)'),
(96, 23, 'Responsive Viewport', 'U008', 'Boolean', NULL, 'Should be Yes', 'Detail factor Responsive Viewport'),
(97, 23, 'Text Too Small to Read', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Text Too Small to Read'),
(98, 23, 'Touch Targets Too Close', 'U005', 'Zero', 0.00, 'NULL', 'Detail factor Touch Targets Too Close'),
(99, 23, 'Horizontal Scroll Present', 'U008', 'BooleanInverse', NULL, 'Should be No', 'Detail factor Horizontal Scroll Present'),
(100, 1, 'Large hero image slows down LCP', 'U004', 'Medium', NULL, 'NULL', 'Detail factor Large hero image slows down LCP'),
(101, 2, 'Unused JavaScript increases blocking time', 'U004', 'Medium', NULL, 'NULL', 'Detail factor Unused JavaScript increases blocking time'),
(102, 4, 'Render-blocking CSS delays first paint', 'U004', 'Low', NULL, 'NULL', 'Detail factor Render-blocking CSS delays first paint'),
(103, 5, 'Large above-fold images slow visual completion', 'U004', 'Low', NULL, 'NULL', 'Detail factor Large above-fold images slow visual completion'),
(104, 7, 'Missing alt text on images', 'U004', 'Low', NULL, 'NULL', 'Detail factor Missing alt text on images'),
(105, 6, 'Low color contrast on body text', 'U004', 'Low', NULL, 'NULL', 'Detail factor Low color contrast on body text'),
(106, 8, 'Form inputs missing labels', 'U004', 'Low', NULL, 'NULL', 'Detail factor Form inputs missing labels'),
(107, 12, 'Mixed content loaded over HTTP', 'U004', 'Low', NULL, 'NULL', 'Detail factor Mixed content loaded over HTTP'),
(108, 13, 'JavaScript runtime errors in console', 'U004', 'Low', NULL, 'NULL', 'Detail factor JavaScript runtime errors in console'),
(109, 16, 'Outdated third-party libraries', 'U004', 'Low', NULL, 'NULL', 'Detail factor Outdated third-party libraries'),
(110, 19, 'Meta description missing on some pages', 'U004', 'Low', NULL, 'NULL', 'Detail factor Meta description missing on some pages'),
(111, 21, 'Robots.txt blocking key pages', 'U004', 'Low', NULL, 'NULL', 'Detail factor Robots.txt blocking key pages'),
(112, 23, 'Touch targets too close together', 'U004', 'Low', NULL, 'NULL', 'Detail factor Touch targets too close together');

SET FOREIGN_KEY_CHECKS=1;