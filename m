Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q79AQ-0001cX-L8
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 12:31:46 -0400
Received: from [140.186.70.92] (port=45273 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q79AM-0001ax-6h
	for grub-devel@gnu.org; Tue, 05 Apr 2011 12:31:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gilson.santos@redepontocerto.com.br>)
	id 1Q79AH-0006dR-QK
	for grub-devel@gnu.org; Tue, 05 Apr 2011 12:31:39 -0400
Received: from linus.vbnet.com.br ([200.230.208.126]:60058
	helo=linus-new.vbnet.com.br) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gilson.santos@redepontocerto.com.br>)
	id 1Q79AG-0006bv-Pv
	for grub-devel@gnu.org; Tue, 05 Apr 2011 12:31:37 -0400
Received: from [192.168.2.172] (kenny.vbnet.com.br [200.230.208.19])
	by linus-new.vbnet.com.br (Postfix) with ESMTP id 4CC748E0857
	for <grub-devel@gnu.org>; Tue,  5 Apr 2011 13:31:21 -0300 (BRT)
Message-ID: <4D9B4418.9030506@redepontocerto.com.br>
Date: Tue, 05 Apr 2011 13:32:24 -0300
From: "gilson.santos@redepontocerto.com.br"
	<gilson.santos@redepontocerto.com.br>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; pt-BR;
	rv:1.9.2.4) Gecko/20100608 Thunderbird/3.1
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20110405160931.B5E3C9F8155@spike.embryo.com.br>
In-Reply-To: <20110405160931.B5E3C9F8155@spike.embryo.com.br>
Content-Type: multipart/alternative;
	boundary="------------030408080106000201080004"
X-Embryo-MailScanner-Information: Please contact the ISP for more information
X-MailScanner-ID: 4CC748E0857.302A8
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
X-List-Received-Date: Tue, 05 Apr 2011 16:31:45 -0000

This is a multi-part message in MIME format.
--------------030408080106000201080004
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

-- 

*Gilson Figueiredo*
*
- Projetos -
* * Rede Ponto Certo*
(011) 3351-2510 ramal: 12416
www.redepontocerto.com.br *
gilson.santos@redepontocerto.com.br
*

--------------030408080106000201080004
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <meta content="text/html; charset=ISO-8859-1"
      http-equiv="Content-Type">
    <title></title>
  </head>
  <body bgcolor="#ffffff" text="#000000">
    Ok, Collin <br>
    <br>
    So a think in use "lspci" because my two motherboard is not equal,
    the chipset and video card is different, but i think to use "lswh" i
    not shure about it works, in GRUB legancy i not see any commands for
    help with to create a performs conditions <br>
    <br>
    &nbsp;<br>
    <br>
    Em 5/4/2011 13:01, <a class="moz-txt-link-abbreviated" href="mailto:grub-devel-request@gnu.org">grub-devel-request@gnu.org</a> escreveu:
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
    <div class="moz-signature">-- <br>
      <title></title>
      <br>
      <b>Gilson Figueiredo</b><br>
      <b><br>
        - Projetos -<br>
      </b> <b><font color="blue"> Rede <font color="red"> Ponto<font
              color="blue"> Certo</font></font></font></b>
      <font color="blue"><font color="red"><font color="blue"><br>
            <font color="gray">(011) 3351-2510 ramal: 12416</font><br>
            <a class="moz-txt-link-abbreviated" href="http://www.redepontocerto.com.br">www.redepontocerto.com.br</a>
            <b><br>
              <a class="moz-txt-link-abbreviated" href="mailto:gilson.santos@redepontocerto.com.br">gilson.santos@redepontocerto.com.br</a><br>
            </b> </font></font></font></div>
  </body>
</html>

--------------030408080106000201080004--

