Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4qjR-0005pW-BD
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2016 09:53:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52664)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joonas.lahtinen@linux.intel.com>) id 1c4pfv-0002oe-7R
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:45:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joonas.lahtinen@linux.intel.com>) id 1c4pfq-0005pS-SU
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:45:55 -0500
Received: from mga01.intel.com ([192.55.52.88]:50005)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <joonas.lahtinen@linux.intel.com>)
	id 1c4pfq-0005oc-DR
	for grub-devel@gnu.org; Thu, 10 Nov 2016 08:45:50 -0500
Received: from orsmga002.jf.intel.com ([10.7.209.21])
	by fmsmga101.fm.intel.com with ESMTP; 10 Nov 2016 05:45:45 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.31,619,1473145200"; 
   d="scan'208";a="2354011"
Received: from jlahtine-desk.ger.corp.intel.com ([10.252.26.164])
	by orsmga002.jf.intel.com with ESMTP; 10 Nov 2016 05:45:44 -0800
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: grub-devel@gnu.org
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 2/2] serial: Poll USB devices if usbX serial port is missing
Date: Thu, 10 Nov 2016 15:45:39 +0200
Message-Id: <1478785539-2919-2-git-send-email-joonas.lahtinen@linux.intel.com>
X-Mailer: git-send-email 2.7.4
In-Reply-To: <1478785539-2919-1-git-send-email-joonas.lahtinen@linux.intel.com>
References: <1478785539-2919-1-git-send-email-joonas.lahtinen@linux.intel.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.88
X-Mailman-Approved-At: Thu, 10 Nov 2016 09:53:34 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Nov 2016 13:45:56 -0000

If usbX serial port is missing, try to poll USB devices. This makes them
appear at least on Intel NUC devices DN2820FYKH and DCCP847DYE.

This fixes cases where you try to configure usbX serial at the beginning
of a script, like:

  serial usb0 --speed=115200 --word=8 --parity=none --stop=1
  terminal_output --append serial_usb0
  terminal_input --append serial_usb0

Without this patch the above would fail with:

  serial port `usb0' isn't found

Strangely, adding 'usb' command before the serial initialization
made it work, and even moving the terminal_output and input command
to be before. This is due to the terminal_output command detecting
"serial_usb" and running USB polling if the output is missing. 'usb'
command from usbtest module always polls USB devices.

As it is the logical thing to configure the serial port before adding
it as an output or input, this patch makes things works as expected.
Most online resources mentioning GRUB and USB serial adapters also do
mention the above order, so there must be quite many struggling with
this problem on platforms where USB needs to be polled in order for
the detection to happen.

Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
---
 grub-core/term/serial.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/grub-core/term/serial.c b/grub-core/term/serial.c
index db80b3b..1f856a2 100644
--- a/grub-core/term/serial.c
+++ b/grub-core/term/serial.c
@@ -191,6 +191,7 @@ grub_cmd_serial (grub_extcmd_context_t ctxt, int argc, char **args)
   struct grub_serial_port *port;
   struct grub_serial_config config;
   grub_err_t err;
+  int again;
 
   if (state[OPTION_UNIT].set)
     {
@@ -212,7 +213,25 @@ grub_cmd_serial (grub_extcmd_context_t ctxt, int argc, char **args)
   if (!name)
     name = "com0";
 
-  port = grub_serial_find (name);
+  again = 0;
+  while(1)
+    {
+      port = grub_serial_find (name);
+
+      if (port || again)
+	break;
+
+      if (grub_memcmp (name, "usb", sizeof ("usb") - 1) == 0)
+	{
+	  grub_usb_poll_devices(1);
+	  again = 1;
+	}
+      else
+	{
+	  break;
+	}
+    }
+
   if (!port)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, 
 		       N_("serial port `%s' isn't found"),
-- 
2.7.4


