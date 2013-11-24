Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VkaSU-0007RZ-Ja
	for mharc-grub-devel@gnu.org; Sun, 24 Nov 2013 09:14:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43398)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <catalin.bungetzianu@t-online.de>) id 1VkaSL-0007Cx-1I
	for grub-devel@gnu.org; Sun, 24 Nov 2013 09:14:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <catalin.bungetzianu@t-online.de>) id 1VkaSD-00046a-LN
	for grub-devel@gnu.org; Sun, 24 Nov 2013 09:14:36 -0500
Received: from mailout06.t-online.de ([194.25.134.19]:54365)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <catalin.bungetzianu@t-online.de>) id 1VkaSD-00046O-Bg
	for grub-devel@gnu.org; Sun, 24 Nov 2013 09:14:29 -0500
Received: from fwd28.aul.t-online.de (fwd28.aul.t-online.de )
	by mailout06.t-online.de with smtp 
	id 1VkaSA-0005Lu-Mg; Sun, 24 Nov 2013 15:14:26 +0100
Received: from [192.9.200.10]
	(b7fKx-Zr8hOe0Zp6VMIGoUe+MZ3TwpDcEUdqGd9LU729m+j5zuzLdM0Lgj9boXKZj7@[79.207.61.150])
	by fwd28.t-online.de
	with esmtp id 1VkaS3-1cbhPk0; Sun, 24 Nov 2013 15:14:19 +0100
Message-ID: <529209BA.5030301@t-online.de>
Date: Sun, 24 Nov 2013 15:14:18 +0100
From: CGC Bungetzianu <catalin.bungetzianu@t-online.de>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: PATA module extension for ATA/RAID controller SIL680
Content-Type: multipart/alternative;
	boundary="------------070204070902020907090201"
X-ID: b7fKx-Zr8hOe0Zp6VMIGoUe+MZ3TwpDcEUdqGd9LU729m+j5zuzLdM0Lgj9boXKZj7
X-TOI-MSGID: 5d396bde-b38d-4401-bb61-7f523d982b3d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 194.25.134.19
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
X-List-Received-Date: Sun, 24 Nov 2013 14:14:44 -0000

This is a multi-part message in MIME format.
--------------070204070902020907090201
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

The controller SIL680 has the same register layout as other pata 
controllers.
Only the PCI ID of the device is different. With minimal changes it can 
be integrated.

Catalin


33,34d32
< #define GRUB_SIL680_PCIID 0x06801095
<
356d353
<   int sil680 = 0;
369,372d365
<   else if( pciid == GRUB_SIL680_PCIID)
<     {
<       sil680 = 1;
<     }
375c368
<   if (!cs5536 && !sil680 && (class >> 16 != 0x0101))
---
 >   if (!cs5536 && (class >> 16 != 0x0101))
386,387d378
<       else if (sil680)
<     compat = 1;


--------------070204070902020907090201
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=ISO-8859-1">
  </head>
  <body bgcolor="#FFFFFF" text="#000000">
    <big><tt>The controller SIL680 has the same register layout as other
        pata controllers.<br>
        Only the PCI ID of the device is different. With minimal changes
        it can be integrated.<br>
        <br>
        Catalin<br>
        <br>
        <br>
        33,34d32</tt><tt><br>
      </tt><tt>&lt; #define GRUB_SIL680_PCIID 0x06801095</tt><tt><br>
      </tt><tt>&lt; </tt><tt><br>
      </tt><tt>356d353</tt><tt><br>
      </tt><tt>&lt;&nbsp;&nbsp; int sil680 = 0;</tt><tt><br>
      </tt><tt>369,372d365</tt><tt><br>
      </tt><tt>&lt;&nbsp;&nbsp; else if( pciid == GRUB_SIL680_PCIID)</tt><tt><br>
      </tt><tt>&lt;&nbsp;&nbsp;&nbsp;&nbsp; {</tt><tt><br>
      </tt><tt>&lt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sil680 = 1;</tt><tt><br>
      </tt><tt>&lt;&nbsp;&nbsp;&nbsp;&nbsp; }</tt><tt><br>
      </tt><tt>375c368</tt><tt><br>
      </tt><tt>&lt;&nbsp;&nbsp; if (!cs5536 &amp;&amp; !sil680 &amp;&amp; (class
        &gt;&gt; 16 != 0x0101))</tt><tt><br>
      </tt><tt>---</tt><tt><br>
      </tt><tt>&gt;&nbsp;&nbsp; if (!cs5536 &amp;&amp; (class &gt;&gt; 16 !=
        0x0101))</tt><tt><br>
      </tt><tt>386,387d378</tt><tt><br>
      </tt><tt>&lt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else if (sil680)</tt><tt><br>
      </tt><tt>&lt; &nbsp;&nbsp; &nbsp;compat = 1;</tt><tt><br>
      </tt></big><br>
  </body>
</html>

--------------070204070902020907090201--

