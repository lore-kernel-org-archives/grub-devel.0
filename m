Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mr2gM-0002mm-O3
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 00:45:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mr2gK-0002mh-MC
	for grub-devel@gnu.org; Fri, 25 Sep 2009 00:45:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mr2gF-0002mK-0x
	for grub-devel@gnu.org; Fri, 25 Sep 2009 00:45:19 -0400
Received: from [199.232.76.173] (port=55865 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mr2gE-0002mD-Qn
	for grub-devel@gnu.org; Fri, 25 Sep 2009 00:45:14 -0400
Received: from mail-px0-f178.google.com ([209.85.216.178]:50250)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ubuntu1user@gmail.com>) id 1Mr2gE-0007Mh-Ca
	for grub-devel@gnu.org; Fri, 25 Sep 2009 00:45:14 -0400
Received: by pxi8 with SMTP id 8so2792585pxi.27
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 21:45:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=7xyJN2pdikTi7S5Ww0JijIJu/5APL4fpAvyLvlM67hQ=;
	b=hdCP3rrsYcYINV5NohUZ2g6+OJntAUWQuFLSvoFtmuViGQb9Q8wNtGHVmyff7q6jF1
	P2H8GOFzQ27YKdP6Pd/Vdxcjdfb0v6Y1vgnVNeUoXRPF19oeK/ZCjEw5qFMEmvPooCvH
	Hbn6zd0mO2oXlp8Ptb4uwJaUoEcV2VoMifmbs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=K1sV8FcuJ6xSRDc3g3+TZPd2r5QhFn4qvVz3LxbVGY7ReQNkyUtiHHwf2z8WA48fXU
	PsZfNmoMRO/GB/pyGg0yhx7dUqSO5Oxy/uRBCAdkqMLzRiYe4reS7MsYG8y1KI0jYT74
	PU/lCDu/ZyKl2mdmn3uQOZk9ZOvVKSwMST6Ek=
Received: by 10.115.67.30 with SMTP id u30mr5952253wak.119.1253853912899;
	Thu, 24 Sep 2009 21:45:12 -0700 (PDT)
Received: from ?192.168.1.101? (or-71-53-71-107.dhcp.embarqhsd.net
	[71.53.71.107])
	by mx.google.com with ESMTPS id 23sm177405pxi.13.2009.09.24.21.45.11
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 24 Sep 2009 21:45:11 -0700 (PDT)
Message-ID: <4ABC4AD5.8070302@gmail.com>
Date: Thu, 24 Sep 2009 21:45:09 -0700
From: Dean Loros <ubuntu1user@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.1.4pre) Gecko/20090924 Shredder/3.0pre
MIME-Version: 1.0
To: Colin Watson <cjwatson@ubuntu.com>, 
	Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
X-Enigmail-Version: 0.96a
Content-Type: multipart/alternative;
	boundary="------------060704010901060900050502"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: Current Grub2 & problem with /boot on different drive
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
X-List-Received-Date: Fri, 25 Sep 2009 04:45:21 -0000

This is a multi-part message in MIME format.
--------------060704010901060900050502
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Greetings Colin & Vladimir--
Tried the patched grub2--I've gone back to the 3 1/2 minutes to menu
with it--before it was 3 min 50 sec--so it is a slight improvement--any
other ideas?

Cheers!!!
Dean
> I am "pub-crawling" tonight--I will do that tonight after (if I am
> able ;)  )--if not, I will do it tomorrow evening (after 6pm
> Pacific)----Here's to it working much better--have a pint tonight for
> it working well.
>
> Cheers!!!
>
> Dean
>
> On Wed, Sep 23, 2009 at 10:51 AM, Colin Watson <cjwatson@ubuntu.com
> <mailto:cjwatson@ubuntu.com>> wrote:
> On Tue, Sep 22, 2009 at 07:11:44AM -0700, Dean Loros wrote:
> > What do you think of Vladimir's WIP patch?  I'm "game" to give it a
> > whirl...I have not had time to really look thru all the changes, but
> > almost anything would be better than the current time to menu.
>
> Could you try upgrading grub-common and grub-pc from my PPA? They aren't
> there yet, but should be fairly soon.
>
>  https://launchpad.net/~cjwatson/+archive/ppa
> <https://launchpad.net/%7Ecjwatson/+archive/ppa>
>
> Make sure that you run 'sudo grub-install <your boot device>' after
> installation and before rebooting. (The package may manage to do this
> automatically, but it's best to make sure.)
>
> Thanks,
>
> --
> Colin Watson                                      
> [cjwatson@ubuntu.com <mailto:cjwatson@ubuntu.com>]

-- 
Dean Loros
autocrosser at ubuntuforums.org
Performance by Design Ltd.


--------------060704010901060900050502
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>

<meta http-equiv="content-type" content="text/html; charset=ISO-8859-1">
</head>
<body text="#000000" bgcolor="#ffffff">
Greetings Colin &amp; Vladimir--<br>
Tried the patched grub2--I've gone back to the 3 1/2 minutes to menu
with it--before it was 3 min 50 sec--so it is a slight improvement--any
other ideas?<br>
<br>
Cheers!!!<br>
Dean<br>
<blockquote type="cite">I am "pub-crawling" tonight--I will do that
tonight after (if I am able
;)&nbsp; )--if not, I will do it tomorrow evening (after 6pm
Pacific)----Here's to it working much better--have a pint tonight for
it working well.<br>
  <br>
Cheers!!!<br>
  <br>
Dean<br>
  <br>
On Wed, Sep 23, 2009 at 10:51 AM, Colin Watson <span dir="ltr">&lt;<a
 href="mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>&gt;</span>
wrote:<br>
  <div class="im">On Tue, Sep 22, 2009 at 07:11:44AM -0700, Dean Loros
wrote:<br>
&gt; What do you think of Vladimir's WIP patch? &nbsp;I'm "game" to give it a<br>
&gt; whirl...I have not had time to really look thru all the changes,
but<br>
&gt; almost anything would be better than the current time to menu.<br>
  <br>
  </div>
Could you try upgrading grub-common and grub-pc from my PPA? They aren't<br>
there yet, but should be fairly soon.<br>
  <br>
&nbsp;<a href="https://launchpad.net/%7Ecjwatson/+archive/ppa"
 target="_blank">https://launchpad.net/~cjwatson/+archive/ppa</a><br>
  <br>
Make sure that you run 'sudo grub-install &lt;your boot device&gt;'
after<br>
installation and before rebooting. (The package may manage to do this<br>
automatically, but it's best to make sure.)<br>
  <br>
Thanks,<br>
  <font color="#888888"><br>
--<br>
Colin Watson &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; [<a
 href="mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>]</font></blockquote>
<br>
<pre class="moz-signature" cols="72">-- 
Dean Loros
autocrosser at ubuntuforums.org
Performance by Design Ltd.</pre>
</body>
</html>

--------------060704010901060900050502--


