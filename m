Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GF5hv-0002vq-G1
	for mharc-grub-devel@gnu.org; Mon, 21 Aug 2006 05:04:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GF5ht-0002tW-BA
	for grub-devel@gnu.org; Mon, 21 Aug 2006 05:04:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GF5hs-0002rr-3m
	for Grub-devel@gnu.org; Mon, 21 Aug 2006 05:04:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GF5hr-0002rH-Qy
	for Grub-devel@gnu.org; Mon, 21 Aug 2006 05:04:27 -0400
Received: from [66.249.82.237] (helo=wx-out-0506.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GF5pD-0001mx-C9
	for Grub-devel@gnu.org; Mon, 21 Aug 2006 05:12:03 -0400
Received: by wx-out-0506.google.com with SMTP id i26so1571977wxd
	for <Grub-devel@gnu.org>; Mon, 21 Aug 2006 02:04:26 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=bjgNue4Hum2TsBl3NnDAvV8LB4PnOQT/gJWWDdu/VE2fhj9lFrt4Fyx7Q9N8XymyHRNXmaQNGKfnxcC2LcgudM0a5SfIbhQ4bPoHmO0LadB6M8dG9xqt+cq/0nfOiOkKf7gHscBhmRzm6VauWEe+Hx0vfCBvrkipffEo4uB6+gA=
Received: by 10.70.69.11 with SMTP id r11mr9172517wxa;
	Mon, 21 Aug 2006 02:04:26 -0700 (PDT)
Received: by 10.70.50.19 with HTTP; Mon, 21 Aug 2006 02:04:26 -0700 (PDT)
Message-ID: <209fb0720608210204o431e144ejbdc990b3cc4e9736@mail.gmail.com>
Date: Mon, 21 Aug 2006 11:04:26 +0200
From: "Michele Montagni" <aismike@gmail.com>
To: Grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_33846_20498801.1156151066532"
Cc: 
Subject: Failed to configure/make under Cygwin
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
X-List-Received-Date: Mon, 21 Aug 2006 09:04:29 -0000

------=_Part_33846_20498801.1156151066532
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I've tried compiling GRUB 1.94 in Cygwin under Windows 2000, but "configure"
fails with the following messages:

 checking whether objcopy works for absolute addresses... no
configure: error: GRUB requires a working absolute objcopy; upgrade your
binutils

My Cygwin is up-to-date as of today, thus the 'binutils'
package has no later version available. This is the version
information I get by using the commands "ld -v" and "objcopy -V":

 GNU version 2.17.50 20060709

I also downloaded, recompiled and installed the latest version of
'binutils', but the result did not change.
Notice that the same error is obtained while trying to "configure" the old,
legacy GRUB version 0.97 .
Any ideas ?

Michele Montagni
via Sabotino 16
21100 Varese - Italy
------------------------------
phone: +39(0332)23.83.87
fax:      +39(0332)23.45.72
cell.:     +39(349)10.14.550

------=_Part_33846_20498801.1156151066532
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>I've tried compiling GRUB 1.94 in Cygwin under Windows 2000, but &quot;configure&quot; fails with the following messages:</div>
<div><br>&nbsp;checking whether objcopy works for absolute addresses... no</div>
<div>configure: error: GRUB requires a working absolute objcopy;&nbsp;upgrade your binutils</div>
<p>My Cygwin is up-to-date as of today, thus the 'binutils' <br>package has no later version available. This is the version <br>information I get by using the commands &quot;ld -v&quot; and &quot;objcopy -V&quot;:</p>
<p>&nbsp;GNU version 2.17.50 20060709</p>
<p>I also downloaded, recompiled and installed the latest version of 'binutils', but the result did not change.<br>Notice that the same error is obtained while trying to &quot;configure&quot; the old, legacy GRUB version 
0.97 . </p>
<div>Any ideas ?</div>
<div><br>Michele Montagni<br>via Sabotino 16<br>21100 Varese - Italy<br>------------------------------<br>phone: +39(0332)23.83.87<br>fax:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;+39(0332)23.45.72<br>cell.:&nbsp;&nbsp;&nbsp;&nbsp; +39(349)10.14.550&nbsp;&nbsp;&nbsp;&nbsp; </div>

------=_Part_33846_20498801.1156151066532--


