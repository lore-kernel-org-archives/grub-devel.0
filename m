Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TTcyt-0002SB-VL
	for mharc-grub-devel@gnu.org; Wed, 31 Oct 2012 14:25:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44692)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TTcyn-0002Qm-So
	for grub-devel@gnu.org; Wed, 31 Oct 2012 14:25:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TTcyh-0002Ra-Ah
	for grub-devel@gnu.org; Wed, 31 Oct 2012 14:25:29 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:15975)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TTcyh-0002R8-6r
	for grub-devel@gnu.org; Wed, 31 Oct 2012 14:25:23 -0400
X-Authority-Analysis: v=2.0 cv=Q6tQEvKa c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=Qsx_du5GiBkA:10 a=T3ddMRUbpJkA:10 a=IghNSjRqdaIA:10
	a=S1A5HrydsesA:10 a=8nJEP1OIZ-IA:10 a=fxJcL_dCAAAA:8
	a=veuP-Q-5DrYA:10 a=danhDmx_AAAA:8 a=QfKxxUxMAAAA:8
	a=Sc1fZkeAxrEtkd1Oy1QA:9 a=wPNLvfGTeEIA:10
	a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:64153] helo=[10.1.1.235])
	by cdptpa-oedge01.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id A9/69-18765-11D61905; Wed, 31 Oct 2012 18:25:21 +0000
Message-ID: <50916D10.9030000@ubuntu.com>
Date: Wed, 31 Oct 2012 14:25:20 -0400
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:16.0) Gecko/20121010 Thunderbird/16.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Possible EFI memory corruption?
X-Enigmail-Version: 1.4.5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.120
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
X-List-Received-Date: Wed, 31 Oct 2012 18:25:34 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

I've been trying to help troubleshoot a problem a user has where grub
appears to hang before booting the kernel when he does not have a USB
device plugged in at boot time.  I had him enable debug messages and
the last one is a malloc in script.c after an append once he executes
the boot command, so it doesn't appear to be making it to the linux
boot function and jumping to the kernel.

I'm not sure where to proceed from here, so perhaps someone else could
be of help?  The original bug report is here:

https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1069772

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with Mozilla - http://www.enigmail.net/

iQEcBAEBAgAGBQJQkW0QAAoJEJrBOlT6nu759IIH/RMto2mn0MTdB+XkXKRmZSCe
aOhL0EfkTGcpzm+OdBMooSsElBi/EC9sTf0KJN2AFq8CevYB1+5Ug53BtkbJ4B0v
IjH+z6tEQm931BpzMun/oU3wl/ayK+4iBFG76/juOGp7SBEYJ7EkI1UN68crsSo4
F0cjUIqwmDorD2dm+eXpQ+0T3lCpUu4bhC0mBvv2OB9Z7sQFHVfsuFw8rYGcQZ7Z
uSeW6hIQrpn+XgA8RPMnNKh+wnT8BPkXxdBSMllDRIEXTdqvtpw6L4WosQqAkhwl
3posDtyj1BpaWieFm7IEoXLPx19QN2pYSteBQDkxO6mdrrAVBfWcZbx7L9Xf8ec=
=NQ5v
-----END PGP SIGNATURE-----

