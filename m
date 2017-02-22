Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cgTrp-0008F5-CH
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2017 05:09:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34050)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthias.lange@kernkonzept.com>) id 1cgTrk-0008CK-Lk
	for grub-devel@gnu.org; Wed, 22 Feb 2017 05:09:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthias.lange@kernkonzept.com>) id 1cgTrg-0008Tt-JM
	for grub-devel@gnu.org; Wed, 22 Feb 2017 05:09:44 -0500
Received: from serv1.kernkonzept.com ([88.99.87.17]:40701
	helo=mx1.kernkonzept.com)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <matthias.lange@kernkonzept.com>)
	id 1cgTrg-0008Se-C7
	for grub-devel@gnu.org; Wed, 22 Feb 2017 05:09:40 -0500
Received: from [178.24.73.78] (helo=triton.dd1.int.kernkonzept.com)
	by mx1.kernkonzept.com with esmtpsa
	(TLSv1.2:ECDHE-RSA-AES128-SHA256:128) (Exim 4.88) id 1cgTrc-0005w0-1O
	for grub-devel@gnu.org; Wed, 22 Feb 2017 11:09:36 +0100
From: Matthias Lange <matthias.lange@kernkonzept.com>
To: grub-devel@gnu.org
Subject: [PATCH 2/3] serial: Move static ns8250 functions to ns8250 interface
Date: Wed, 22 Feb 2017 11:09:26 +0100
Message-Id: <1487758167-5905-3-git-send-email-matthias.lange@kernkonzept.com>
X-Mailer: git-send-email 2.7.4
In-Reply-To: <1487758167-5905-1-git-send-email-matthias.lange@kernkonzept.com>
References: <1487758167-5905-1-git-send-email-matthias.lange@kernkonzept.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 88.99.87.17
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
X-List-Received-Date: Wed, 22 Feb 2017 10:09:46 -0000

In order to reuse some ns8250 functions in other ns8250 compatible
drivers this change makes a few functions non-static and adds them
to the ns8250 interface in the ns8250.h header file.

Signed-off-by: Matthias Lange <matthias.lange@kernkonzept.com>
---
 grub-core/term/ns8250.c |  8 ++++----
 include/grub/ns8250.h   | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 52 insertions(+), 4 deletions(-)

diff --git a/grub-core/term/ns8250.c b/grub-core/term/ns8250.c
index acc05eb..051021a 100644
--- a/grub-core/term/ns8250.c
+++ b/grub-core/term/ns8250.c
@@ -57,7 +57,7 @@ io_port_write (struct grub_serial_port *port, unsigned char value, grub_addr_t r
 }
 
 /* Convert speed to divisor.  */
-static unsigned short
+unsigned short
 serial_get_divisor (const struct grub_serial_port *port,
 		    const struct grub_serial_config *config)
 {
@@ -153,7 +153,7 @@ do_real_config (struct grub_serial_port *port)
 }
 
 /* Fetch a key.  */
-static int
+int
 serial_hw_fetch (struct grub_serial_port *port)
 {
   do_real_config (port);
@@ -164,7 +164,7 @@ serial_hw_fetch (struct grub_serial_port *port)
 }
 
 /* Put a character.  */
-static void
+void
 serial_hw_put (struct grub_serial_port *port, const int c)
 {
   grub_uint64_t endtime;
@@ -201,7 +201,7 @@ serial_hw_put (struct grub_serial_port *port, const int c)
    STOP_BIT_LEN is the length of the stop bit. The possible values for
    WORD_LEN, PARITY and STOP_BIT_LEN are defined in the header file as
    macros.  */
-static grub_err_t
+grub_err_t
 serial_hw_configure (struct grub_serial_port *port,
 		     struct grub_serial_config *config)
 {
diff --git a/include/grub/ns8250.h b/include/grub/ns8250.h
index 7947ba9..8c15855 100644
--- a/include/grub/ns8250.h
+++ b/include/grub/ns8250.h
@@ -20,6 +20,8 @@
 #ifndef GRUB_NS8250_HEADER
 #define GRUB_NS8250_HEADER	1
 
+#include <grub/serial.h>
+
 /* Macros.  */
 
 /* The offsets of UART registers.  */
@@ -75,6 +77,52 @@
 
 grub_port_t
 grub_ns8250_hw_get_port (const unsigned int unit);
+
+/**
+ * \brief Configure and setup a serial port.
+ *
+ * \param port    The serial port that should be set up.
+ * \param config  The configuration that should be applied to the serial port.
+ *
+ * \retval GRUB_ERR_NONE          Serial port setup and configured successfully.
+ * \retval GRUB_ERR_BAD_ARGUMENT  Unsupported serial configuration.
+ */
+grub_err_t
+serial_hw_configure (struct grub_serial_port *port,
+                     struct grub_serial_config *config);
+
+/**
+ * \brief Calculate the divisor for a given baud rate.
+ *
+ * \param port    The serial port for which the divisor needs to be calculated.
+ * \param config  The configuration with the wanted baud rate.
+ *
+ * \retval 0   No divisor could be calculated
+ * \retval >0  The divisor that needs to be programmed into the UART.
+ */
+unsigned short
+serial_get_divisor (const struct grub_serial_port *port,
+                    const struct grub_serial_config *config);
+
+/**
+ * \brief Send a character over a serial port.
+ *
+ * \param port  The serial port over which the character should be send.
+ * \param c     The character to send over the serial port.
+ */
+void
+serial_hw_put (struct grub_serial_port *port, const int c);
+
+/**
+ * \brief Read a character from a serial port.
+ *
+ * \param port  The serial port to read the character from.
+ *
+ * \return  The character read from the serial port.
+ */
+int
+serial_hw_fetch (struct grub_serial_port *port);
+
 #endif
 
 #endif /* ! GRUB_SERIAL_MACHINE_HEADER */
-- 
2.7.4


