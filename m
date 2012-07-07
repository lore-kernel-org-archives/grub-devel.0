Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SniEj-00036p-TD
	for mharc-grub-devel@gnu.org; Sat, 07 Jul 2012 23:32:41 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48994)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <perso@maisondouf.fr>) id 1SnTdc-0005cr-9B
	for grub-devel@gnu.org; Sat, 07 Jul 2012 07:57:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <perso@maisondouf.fr>) id 1SnTda-0001MJ-NK
	for grub-devel@gnu.org; Sat, 07 Jul 2012 07:57:23 -0400
Received: from 9.mo1.mail-out.ovh.net ([178.32.108.172]:35380
	helo=mo1.mail-out.ovh.net) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <perso@maisondouf.fr>) id 1SnTda-0001MA-Go
	for grub-devel@gnu.org; Sat, 07 Jul 2012 07:57:22 -0400
Received: from mail194.ha.ovh.net (b9.ovh.net [213.186.33.59])
	by mo1.mail-out.ovh.net (Postfix) with SMTP id 4D4CC100077D
	for <grub-devel@gnu.org>; Sat,  7 Jul 2012 14:02:19 +0200 (CEST)
Received: from b0.ovh.net (HELO queueout) (213.186.33.50)
	by b0.ovh.net with SMTP; 7 Jul 2012 13:57:20 +0200
Received: from abordeaux-158-1-109-102.w90-60.abo.wanadoo.fr (HELO
	?192.168.0.3?) (perso@maisondouf.fr@90.60.100.102)
	by ns0.ovh.net with SMTP; 7 Jul 2012 13:57:19 +0200
Message-ID: <4FF8241E.9030402@maisondouf.fr>
Date: Sat, 07 Jul 2012 13:57:18 +0200
From: Alain SAURAT <perso@maisondouf.fr>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:13.0) Gecko/20120615 Thunderbird/13.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Ovh-Mailout: 178.32.228.1 (mo1.mail-out.ovh.net)
Subject: correct diff file
Content-Type: multipart/mixed; boundary="------------060001000208010505020409"
X-Ovh-Tracer-Id: 2602799110738429070
X-Ovh-Remote: 90.60.100.102 (abordeaux-158-1-109-102.w90-60.abo.wanadoo.fr)
X-Ovh-Local: 213.186.33.20 (ns0.ovh.net)
X-OVH-SPAMSTATE: OK
X-OVH-SPAMSCORE: 0
X-OVH-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrfeegkedrjeduucetufdoteggodetrfdofgetucfrrhhofhhilhgvmecuqfggjfenuceurghilhhouhhtmecufedttdenucenucfhrhhomheptehlrghinhcuufetfgfttefvuceophgvrhhsohesmhgrihhsohhnughouhhfrdhfrheqnecujfgurhepkfffhfhrfgggvffutgesmhdtrggrtdefud
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrfeegkedrjeduucetufdoteggodetrfdofgetucfrrhhofhhilhgvmecuqfggjfenuceurghilhhouhhtmecufedttdenucenucfhrhhomheptehlrghinhcuufetfgfttefvuceophgvrhhsohesmhgrihhsohhnughouhhfrdhfrheqnecujfgurhepkfffhfhrfgggvffutgesmhdtrggrtdefud
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 178.32.108.172
X-Mailman-Approved-At: Sat, 07 Jul 2012 23:32:40 -0400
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
X-List-Received-Date: Sat, 07 Jul 2012 11:57:25 -0000

This is a multi-part message in MIME format.
--------------060001000208010505020409
Content-Type: multipart/alternative;
 boundary="------------090304090702090904020307"


--------------090304090702090904020307
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

to follow my first mail, i send you my correct diff file

I've forget to read default option...

regards, alain


--------------090304090702090904020307
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=ISO-8859-1">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <font face="Arial">to follow my first mail, i send you my correct
      diff file <br>
      <br>
      I've forget to read default option...<br>
      <br>
      regards, alain<br>
      <br>
    </font>
  </body>
</html>

--------------090304090702090904020307--

--------------060001000208010505020409
Content-Type: text/x-patch;
 name="20_memtest86+.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="20_memtest86+.diff"

15a16,19
> if [ -f /etc/default/grub ]; then
>   . /etc/default/grub
> fi
> 
25a30,31
>   if [ "$GRUB_TERMINAL" != "serial" ];
>   then
32a39,41
> EOF
>   fi
>   cat << EOF

--------------060001000208010505020409--

