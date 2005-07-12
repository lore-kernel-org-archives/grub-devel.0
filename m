Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsTIu-0005HY-TI
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2005 18:32:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsTIr-0005GW-Kh
	for grub-devel@gnu.org; Tue, 12 Jul 2005 18:32:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsTIp-0005Fn-SE
	for grub-devel@gnu.org; Tue, 12 Jul 2005 18:32:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsTBf-0002fH-AL
	for grub-devel@gnu.org; Tue, 12 Jul 2005 18:25:11 -0400
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DsTCB-0007IQ-WA
	for grub-devel@gnu.org; Tue, 12 Jul 2005 18:25:44 -0400
Received: from [63.246.184.80] (helo=[192.168.0.102])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DsT4V-0004Da-G6
	for grub-devel@gnu.org; Tue, 12 Jul 2005 18:17:47 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42D41013.4040601@yahoo.fr>
References: <42D26452.3010706@yahoo.fr>
	<200507121258.40668.okuji@enbug.org>	<42D3B827.4090103@yahoo.fr>
	<87hdf0p4jy.fsf@student.han.nl>	<42D3C877.3040607@yahoo.fr>	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>
	<877jfwowlo.fsf@student.han.nl> <42D41013.4040601@yahoo.fr>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <e00be9eb71e3b03976ad1fabf0c0d0f6@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 12 Jul 2005 17:17:50 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79e99ce80882ad28f0ca4000b438b7bf32350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: sparc64 port : diffs to powerpc branches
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
X-List-Received-Date: Tue, 12 Jul 2005 22:32:38 -0000

On Jul 12, 2005, at 1:46 PM, Vincent Pelletier wrote:
> Hi.
> Here are the diffs powerpc -> usparc, with some comments below.
> To be used to know which files can be made common.

I will see about moving the easily shared files.

> boot:
> cmain renamed in _start (no asm).

Sparc will need to provide its own cmain.c and init.c; these files 
cannot be shared.

> Special ppc options removed.
> All the ieee1275 functions use the grub_intn_t type (see includes).
> Add explicit casts where needed.

--- powerpc/ieee1275/ieee1275.c 2005-06-21 04:33:51.000000000 +0200
+++ sparc64/ieee1275/ieee1275.c 2005-07-12 20:05:49.000000000 +0200
@@ -42,43 +41,43 @@ grub_ieee1275_finddevice (char *name, gr
   {
     struct find_device_args {
       struct grub_ieee1275_common_hdr common;
-    char *device;
-    grub_ieee1275_phandle_t phandle;
+    grub_intn_t device;
+    grub_intn_t phandle;
     } args;

As we discussed on IRC, "grub_intn_t" should instead be called 
"grub_ieee1275_cell_t", defined as 32 bits on PPC and 64 bits on Sparc.

> Make "exit" call a "no return".
>
> disk:
> Special ppc test removed.
> Types changed.

Sparc should provide its own grub_ieee1275_test_flag(), as this is a 
good and trivially portable abstraction. We will then need a 
consolidated list of flags (common to all IEEE1275 architectures).

> term:
> Type changes.
> Added an environment variable to disable cls (useful to see early 
> messages).

This is useful, but I believe we should use the already-defined "debug" 
environment variable for this. After all, if we have set "debug," we 
probably would like to see the output without the screen being cleared.

> util:
> Brute changes... Like dl, I don't know when it is used, so...

You may very well need a grub-mkimage.c, but you do not need to hack up 
PowerPC's. :)

I will look into these applying some of these changes now...

-Hollis



