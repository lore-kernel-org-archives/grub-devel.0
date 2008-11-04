Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kx9xG-00078c-A6
	for mharc-grub-devel@gnu.org; Mon, 03 Nov 2008 19:39:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kx9xD-000783-FB
	for grub-devel@gnu.org; Mon, 03 Nov 2008 19:39:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kx9xC-00077o-O9
	for grub-devel@gnu.org; Mon, 03 Nov 2008 19:39:31 -0500
Received: from [199.232.76.173] (port=52673 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kx9xC-00077l-Ke
	for grub-devel@gnu.org; Mon, 03 Nov 2008 19:39:30 -0500
Received: from mga03.intel.com ([143.182.124.21]:16664)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <donald.d.dugger@intel.com>) id 1Kx9xC-0000jv-Bs
	for grub-devel@gnu.org; Mon, 03 Nov 2008 19:39:30 -0500
Received: from azsmga001.ch.intel.com ([10.2.17.19])
	by azsmga101.ch.intel.com with ESMTP; 03 Nov 2008 16:39:27 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.33,539,1220252400"; d="scan'208";a="70319286"
Received: from los-vmm.sc.intel.com ([172.25.110.30])
	by azsmga001.ch.intel.com with ESMTP; 03 Nov 2008 16:39:27 -0800
Received: from los-vmm.sc.intel.com (los-vmm.sc.intel.com [127.0.0.1])
	by los-vmm.sc.intel.com (8.13.8/8.13.8) with ESMTP id mA40dQqR022809
	for <grub-devel@gnu.org>; Mon, 3 Nov 2008 16:39:26 -0800
Received: (from ddugger@localhost)
	by los-vmm.sc.intel.com (8.13.8/8.13.8/Submit) id mA40c2ew022770;
	Mon, 3 Nov 2008 16:38:02 -0800
Date: Mon, 3 Nov 2008 16:38:02 -0800
Message-Id: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
X-Authentication-Warning: los-vmm.sc.intel.com: ddugger set sender to
	donald.d.dugger@intel.com using -f
To: grub-devel@gnu.org
From: donald.d.dugger@intel.com
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: [PATCH] PCI serial card support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 04 Nov 2008 00:39:32 -0000

The problem with using a PCI serial card for the console is that many
PCI cards use a different crystal than the IBM PC standard.  This means
that serial drivers wind up computing the wrong divisor when trying to
set the baud rate.  This patch solves this problem by adding the `--base'
parameter to the `serial' command.  The allows you to set the base baud
(typically the highest baud rate supported by the device) so that PCI
cards with non-standard crystal frequencies can be supported.  For example,
the option I use with my PCI serial card is:

	serial --port=0xe880 --speed=115200 --base=921600

Signed-off-by: Don Dugger <donald.d.dugger@intel.com>

diffstat /isis/homeb/intel/patch.d/pci_serial-grub-1103.patch 
 ChangeLog                     |    8 +++++
 include/grub/i386/pc/serial.h |    3 ++
 term/i386/pc/serial.c         |   60 ++++++++++++++++--------------------------
 3 files changed, 35 insertions(+), 36 deletions(-)

----- cut here for pci_serial-grub-1103.patch -----
Index: include/grub/i386/pc/serial.h
===================================================================
--- include/grub/i386/pc/serial.h	(revision 1892)
+++ include/grub/i386/pc/serial.h	(working copy)
@@ -40,6 +40,9 @@
 #define UART_DATA_READY		0x01
 #define UART_EMPTY_TRANSMITTER	0x20
 
+/* Default base baud */
+#define UART_BASE_BAUD		115200
+
 /* The type of parity.  */
 #define UART_NO_PARITY		0x00
 #define UART_ODD_PARITY		0x08
Index: ChangeLog
===================================================================
--- ChangeLog	(revision 1892)
+++ ChangeLog	(working copy)
@@ -1,3 +1,11 @@
+2008-11-03  Don Dugger <donald.d.dugger@intel.com>
+
+	* term/i386/pc/serial.c: add `--base' parameter to serial command,
+	allows user to specify base baud for those UARTs that don't follow
+	the PC standard.
+	* include/grub/i386/pc/serial.h: define default base baud value
+	of 115200 (default for PCs).
+
 2008-11-03  Bean  <bean123ch@gmail.com>
 
 	* kern/elf.c (grub_elf32_load): Revert to previous code.
Index: term/i386/pc/serial.c
===================================================================
--- term/i386/pc/serial.c	(revision 1892)
+++ term/i386/pc/serial.c	(working copy)
@@ -48,6 +48,7 @@
   {"word",   'w', 0, "Set the serial port word length", 0, ARG_TYPE_INT},
   {"parity", 'r', 0, "Set the serial port parity",      0, ARG_TYPE_STRING},
   {"stop",   't', 0, "Set the serial port stop bits",   0, ARG_TYPE_INT},
+  {"base",   'b', 0, "Set the serial port base baud",   0, ARG_TYPE_INT},
   {0, 0, 0, 0, 0, 0}
 };
 
@@ -55,7 +56,8 @@
 struct serial_port
 {
   unsigned short port;
-  unsigned short divisor;
+  unsigned int   speed;
+  unsigned int   base;
   unsigned short word_len;
   unsigned int   parity;
   unsigned short stop_bits;
@@ -210,35 +212,9 @@
 
 /* Convert speed to divisor.  */
 static unsigned short
-serial_get_divisor (unsigned int speed)
+serial_get_divisor (unsigned int speed, unsigned int base)
 {
-  unsigned int i;
-
-  /* The structure for speed vs. divisor.  */
-  struct divisor
-  {
-    unsigned int speed;
-    unsigned short div;
-  };
-
-  /* The table which lists common configurations.  */
-  /* 1843200 / (speed * 16)  */
-  static struct divisor divisor_tab[] =
-    {
-      { 2400,   0x0030 },
-      { 4800,   0x0018 },
-      { 9600,   0x000C },
-      { 19200,  0x0006 },
-      { 38400,  0x0003 },
-      { 57600,  0x0002 },
-      { 115200, 0x0001 }
-    };
-
-  /* Set the baud rate.  */
-  for (i = 0; i < sizeof (divisor_tab) / sizeof (divisor_tab[0]); i++)
-    if (divisor_tab[i].speed == speed)
-      return divisor_tab[i].div;
-  return 0;
+  return ((base << 4) + (speed << 3)) / (speed << 4);
 }
 
 /* The serial version of checkkey.  */
@@ -277,6 +253,7 @@
 serial_hw_init (void)
 {
   unsigned char status = 0;
+  unsigned short divisor;
 
   /* Turn off the interrupt.  */
   grub_outb (0, serial_settings.port + UART_IER);
@@ -285,8 +262,9 @@
   grub_outb (UART_DLAB, serial_settings.port + UART_LCR);
 
   /* Set the baud rate.  */
-  grub_outb (serial_settings.divisor & 0xFF, serial_settings.port + UART_DLL);
-  grub_outb (serial_settings.divisor >> 8, serial_settings.port + UART_DLH);
+  divisor = serial_get_divisor(serial_settings.speed, serial_settings.base);
+  grub_outb (divisor & 0xFF, serial_settings.port + UART_DLL);
+  grub_outb (divisor >> 8, serial_settings.port + UART_DLH);
 
   /* Set the line status.  */
   status |= (serial_settings.parity
@@ -511,11 +489,9 @@
   
   if (state[2].set)
     {
-      unsigned long speed;
 
-      speed = grub_strtoul (state[2].arg, 0, 0);
-      serial_settings.divisor = serial_get_divisor ((unsigned int) speed);
-      if (serial_settings.divisor == 0)
+      serial_settings.speed = (unsigned int )grub_strtoul (state[2].arg, 0, 0);
+      if (serial_settings.speed == 0)
 	{
 	  serial_settings = backup_settings;
 	  return grub_error (GRUB_ERR_BAD_ARGUMENT, "bad speed");
@@ -567,6 +543,17 @@
 	}
     }
 
+  if (state[6].set)
+    {
+
+      serial_settings.base = grub_strtoul (state[6].arg, 0, 0);
+      if (serial_settings.base == 0)
+	{
+	  serial_settings = backup_settings;
+	  return grub_error (GRUB_ERR_BAD_ARGUMENT, "bad base baud");
+	}
+    }
+
   /* Initialize with new settings.  */
   hwiniterr = serial_hw_init ();
   
@@ -606,7 +593,8 @@
                          "serial [OPTIONS...]", "Configure serial port.", options);
   /* Set default settings.  */
   serial_settings.port      = serial_hw_get_port (0);
-  serial_settings.divisor   = serial_get_divisor (9600);
+  serial_settings.speed     = 9600;
+  serial_settings.base      = UART_BASE_BAUD;
   serial_settings.word_len  = UART_8BITS_WORD;
   serial_settings.parity    = UART_NO_PARITY;
   serial_settings.stop_bits = UART_1_STOP_BIT;


