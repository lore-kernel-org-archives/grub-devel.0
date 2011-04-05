Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q79HE-0008EK-KX
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 12:38:48 -0400
Received: from [140.186.70.92] (port=39129 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q79HD-0008By-4A
	for grub-devel@gnu.org; Tue, 05 Apr 2011 12:38:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gilson.santos@redepontocerto.com.br>)
	id 1Q79HC-0000Rx-3B
	for grub-devel@gnu.org; Tue, 05 Apr 2011 12:38:46 -0400
Received: from linus.vbnet.com.br ([200.230.208.126]:46992
	helo=linus-new.vbnet.com.br) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gilson.santos@redepontocerto.com.br>)
	id 1Q79H9-0000PK-1Y; Tue, 05 Apr 2011 12:38:44 -0400
Received: from [192.168.2.172] (kenny.vbnet.com.br [200.230.208.19])
	by linus-new.vbnet.com.br (Postfix) with ESMTP id 7E22F8E07EB;
	Tue,  5 Apr 2011 13:38:18 -0300 (BRT)
Message-ID: <4D9B45B9.1080301@redepontocerto.com.br>
Date: Tue, 05 Apr 2011 13:39:21 -0300
From: "gilson.santos@redepontocerto.com.br"
	<gilson.santos@redepontocerto.com.br>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; pt-BR;
	rv:1.9.2.4) Gecko/20100608 Thunderbird/3.1
MIME-Version: 1.0
To: grub-devel-request@gnu.org, grub-devel@gnu.org
Content-Type: multipart/alternative;
	boundary="------------080002050005020402080301"
X-Embryo-MailScanner-Information: Please contact the ISP for more information
X-MailScanner-ID: 7E22F8E07EB.D1674
X-Embryo-MailScanner: Found to be clean
X-Embryo-MailScanner-SpamCheck: não spam (está em uma lista branca),
	SpamAssassin (not cached, escore=-4.999, requerido 5,
	autolearn=not spam, BAYES_00 -5.00, HTML_MESSAGE 0.00)
X-Embryo-MailScanner-From: gilson.santos@redepontocerto.com.br
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 200.230.208.126
Subject: Re: Grub-devel Digest, Vol 86, Issue 9
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 Apr 2011 16:38:48 -0000

This is a multi-part message in MIME format.
--------------080002050005020402080301
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit




Ok, Collin

So a think in use "lspci" because my two motherboard is not equal, the 
chipset and video card is different, but i think to use "lswh" i not 
shure about it works, in GRUB legancy i not see any commands for help 
with to create a performs conditions

Em 5/4/2011 13:01, grub-devel-request@gnu.org escreveu:
> No, bash is not available in GRUB.  However, the GRUB command line has a
> syntax quite similar to bash, and you can use it to perform conditional
> operations.
>
> At present, though, I don't think there's a way to use PCI configuration
> information in a GRUB script condition.  Perhaps there's something else
> you can base the decision on?


--------------080002050005020402080301
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <meta content="text/html; charset=ISO-8859-1"
      http-equiv="Content-Type">
  </head>
  <body bgcolor="#ffffff" text="#000000">
    <br>
    <br>
    <br>
    <meta content="text/html; charset=ISO-8859-1"
      http-equiv="Content-Type">
    Ok, Collin <br>
    <br>
    So a think in use "lspci" because my two motherboard is not equal,
    the chipset and video card is different, but i think to use "lswh" i
    not shure about it works, in GRUB legancy i not see any commands for
    help with to create a performs conditions <br>
    <br>
    Em 5/4/2011 13:01, <a moz-do-not-send="true"
      class="moz-txt-link-abbreviated"
      href="mailto:grub-devel-request@gnu.org">grub-devel-request@gnu.org</a>
    escreveu:
    <blockquote
      cite="mid:20110405160931.B5E3C9F8155@spike.embryo.com.br"
      type="cite">
      <pre wrap="">No, bash is not available in GRUB.  However, the GRUB command line has a
syntax quite similar to bash, and you can use it to perform conditional
operations.

At present, though, I don't think there's a way to use PCI configuration
information in a GRUB script condition.  Perhaps there's something else
you can base the decision on?
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------080002050005020402080301--

