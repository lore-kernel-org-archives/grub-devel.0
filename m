Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UUaFG-0000H7-27
	for mharc-grub-devel@gnu.org; Tue, 23 Apr 2013 06:14:42 -0400
Received: from eggs.gnu.org ([208.118.235.92]:59684)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UUaFC-0000Gg-DL
	for grub-devel@gnu.org; Tue, 23 Apr 2013 06:14:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UUaF9-00030T-Rf
	for grub-devel@gnu.org; Tue, 23 Apr 2013 06:14:38 -0400
Received: from collab.rosalab.ru ([217.199.216.181]:34452)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UUaF9-0002wc-9a
	for grub-devel@gnu.org; Tue, 23 Apr 2013 06:14:35 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id A0A3029C35C
	for <grub-devel@gnu.org>; Tue, 23 Apr 2013 14:14:32 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id W3eLV9yiayDn for <grub-devel@gnu.org>;
	Tue, 23 Apr 2013 14:14:29 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [10.168.1.56])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 65D9F29C2B8
	for <grub-devel@gnu.org>; Tue, 23 Apr 2013 14:14:29 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: [PATCH] documentation update - draft
Date: Tue, 23 Apr 2013 14:14:28 +0400
Message-ID: <2595738.eKyERY89We@icedphoenix>
User-Agent: KMail/4.9.5 (Linux/3.5.0-26-generic; KDE/4.9.5; x86_64; ; )
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPart29713488.Vu9bSPUyKG"
Content-Transfer-Encoding: 7Bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 217.199.216.181
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Apr 2013 10:14:40 -0000

This is a multi-part message in MIME format.

--nextPart29713488.Vu9bSPUyKG
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"

subj

see attached file

-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru
--nextPart29713488.Vu9bSPUyKG
Content-Disposition: attachment; filename="grub-documentation.patch"
Content-Transfer-Encoding: 7Bit
Content-Type: text/x-patch; charset="UTF-8"; name="grub-documentation.patch"

diff -Naur grub-2.01/docs/grub.texi grub-new/docs/grub.texi
--- grub-2.01/docs/grub.texi	2013-03-28 23:28:47.000000000 +0400
+++ grub-new/docs/grub.texi	2013-04-19 03:45:33.641661014 +0400
@@ -1934,19 +1934,30 @@
 @itemize
 @item label
    A label displays a line of text.
-   
+
    Properties:
+
    @multitable @columnfractions 0.2 0.7
-   @item text @tab The text to display.
-   @item font @tab The font to use for text display.
-   @item color @tab The color of the text.
-   @item align @tab The horizontal alignment of the text within the component. Options are ``left``, ``center``, and ``right``.
+   @item id
+      @tab Set id to ``__timeout__`` to display time, elapsed to booting
+      the default entry.
+   @item text
+      @tab The text to display. If ID is set to ``__timeout__`` and no ``text``
+      property is set then amount of seconds will be shown. If the value of
+      this property is set to ``@@KEYMAP_SHORT@@``, ``@@KEYMAP_MIDDLE@@`` or
+      ``@@KEYMAP_LONG@@`` then predefined hotkey information will be shown.
+   @item font
+      @tab The font to use for text display.
+   @item color
+      @tab The color of the text.
+   @item align
+      @tab The horizontal alignment of the text within the component. Options
+      are ``left``, ``center``, and ``right``.
    @end multitable
 
 @item image
    A component that displays an image.  The image is scaled to fit the
-   component, although the preferred size defaults to the image's original
-   size unless the ``preferred_size`` property is explicitly set.
+   component.
 
    Properties:
 
@@ -1961,17 +1972,40 @@
    Properties:
 
    @multitable @columnfractions 0.2 0.7
-   @item fg_color @tab The foreground color for plain solid color rendering.
-   @item bg_color @tab The background color for plain solid color rendering.
-   @item border_color @tab The border color for plain solid color rendering.
-   @item text_color @tab The text color.
-   @item show_text @tab Boolean value indicating whether or not text should be displayed on the progress bar.  If set to *false*, then no text will be displayed on the bar.  If set to any other value, text will be displayed on the bar.
-   @item bar_style @tab The styled box specification for the frame of the progress bar. Example: ``progress_frame_*.png``
-   @item highlight_style @tab The styled box specification for the highlighted region of the progress bar. This box will be used to paint just the highlighted region of the bar, and will be increased in size as the bar nears completion. Example: ``progress_hl_*.png``.
-   @item text @tab The text to display on the progress bar.  If the progress bar's ID is set to ``__timeout__``, then GRUB will updated this property with an informative message as the timeout approaches.
-   @item value @tab The progress bar current value.  Normally not set manually.
-   @item start @tab The progress bar start value.  Normally not set manually.
-   @item end @tab The progress bar end value.  Normally not set manually.
+   @item id
+      @tab Set id to ``__timeout__`` to display time, elapsed to booting
+      the default entry.
+   @item fg_color
+      @tab The foreground color for plain solid color rendering.
+   @item bg_color
+      @tab The background color for plain solid color rendering.
+   @item border_color
+      @tab The border color for plain solid color rendering.
+   @item text_color
+      @tab The text color.
+   @item font
+      @tab The font to use for the progress bar.
+   @item bar_style
+      @tab The styled box specification for the frame of the progress bar.
+      Example: ``progress_frame_*.png``
+   @item highlight_style
+      @tab The styled box specification for the highlighted region of the
+      progress bar. This box will be used to paint just the highlighted region
+      of the bar, and will be increased in size as the bar nears completion.
+      Example: ``progress_hl_*.png``.
+      If the value of the ``bar_style`` property is equal to 
+      the value of the ``highlight_style`` property
+      then no styled boxes will be drawn.
+   @item text
+      @tab The text to display on the progress bar.  If the progress bar's ID
+      is set to ``__timeout__`` and the value of this property is set to
+      ``@@TIMEOUT_NOTIFICATION_SHORT@@``, ``@@TIMEOUT_NOTIFICATION_MIDDLE@@``
+      or ``@@TIMEOUT_NOTIFICATION_LONG@@``, then GRUB will update this
+      property with an informative message as the timeout approaches.
+   @item theme_dir
+      @tab The full path to the directory where styled boxes are holded.
+      This property should be set if styled boxes are not placed in the
+      default directory.
    @end multitable
 
 @item circular_progress
@@ -1985,6 +2019,9 @@
    Properties:
 
    @multitable @columnfractions 0.3 0.6
+   @item id
+      @tab Set id to ``__timeout__`` to display time, elapsed to booting
+      the default entry.
    @item center_bitmap
       @tab The file name of the image to draw in the center of the component.
    @item tick_bitmap
@@ -1994,14 +2031,16 @@
    @item ticks_disappear
       @tab Boolean value indicating whether tick marks should progressively appear,
       or progressively disappear as *value* approaches *end*.  Specify
-      ``true`` or ``false``.
-   @item value
-      @tab The progress indicator current value.  Normally not set manually.
-   @item start
-      @tab The progress indicator start value.  Normally not set manually.
-   @item end
-      @tab The progress indicator end value.  Normally not set manually.
+      ``true`` or ``false``. Default value is ``false``.
+   @item start_angle
+      @tab The position of the first tick mark to appear or disappear. Measured in
+      ``parrots``, where 1 ``parrot`` equals to 1 / 256 of the full circle.
+   @item theme_dir
+      @tab The full path to the directory where bitmaps are holded.
+      This property should be set if bitmaps are not placed in the
+      default directory.
    @end multitable
+
 @item boot_menu
    Displays the GRUB boot menu.  It allows selecting items and executing them.
 
@@ -2047,10 +2086,13 @@
       @tab The image file pattern for the scroll bar thumb (the part of the scroll
       bar that moves as scrolling occurs).
       Example:  ``scrollbar_thumb_*.png``
-   @item max_items_shown
-      @tab The maximum number of items to show on the menu.  If there are more than
-      *max_items_shown* items in the menu, the list will scroll to make all
-      items accessible.
+   @item visible
+      @tab Show or hide boot menu. Specify ``true`` or ``false``.
+      Default value is ``true``.
+   @item theme_dir
+      @tab The full path to the directory where slyled boxes are holded.
+      This property should be set if styled boxes are not placed in the
+      default directory.
    @end multitable
 
 @item canvas
@@ -2062,7 +2104,7 @@
    The *hbox* container lays out its children from left to right, giving each
    one its preferred width.  The height of each child is set to the maximum of
    the preferred heights of all children.
-   
+
 @item vbox
    The *vbox* container lays out its children from top to bottom, giving each
    one its preferred height.  The width of each child is set to the maximum of

--nextPart29713488.Vu9bSPUyKG--


