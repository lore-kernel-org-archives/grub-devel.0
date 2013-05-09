Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UaGw9-0000Wr-8b
	for mharc-grub-devel@gnu.org; Wed, 08 May 2013 22:50:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42581)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsitze@gmail.com>) id 1UaGw4-0000WD-RY
	for grub-devel@gnu.org; Wed, 08 May 2013 22:50:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsitze@gmail.com>) id 1UaGw1-00047X-Tc
	for grub-devel@gnu.org; Wed, 08 May 2013 22:50:24 -0400
Received: from mail-ob0-x22a.google.com ([2607:f8b0:4003:c01::22a]:46549)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsitze@gmail.com>) id 1UaGw1-00047D-NM
	for grub-devel@gnu.org; Wed, 08 May 2013 22:50:21 -0400
Received: by mail-ob0-f170.google.com with SMTP id er7so1097372obc.29
	for <grub-devel@gnu.org>; Wed, 08 May 2013 19:50:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:content-type;
	bh=w5ewXRrK5iPJCjdgdxKuZV5q1ifHcZfuPAhkAG/Da6g=;
	b=WOzehRTgFRRftdOJXImurhvw4anu92/7eQ4wXXFCtX0NVTPSlyITKBq1HHmgInDklq
	Sw6//dJLEsqzqR55lfK1QbtRw2+fVblxiyJ3L9LY+4UKg2v6Z1NGmYQHBBhKZTp6zpQP
	07C9plcb0k6iNfW+w4Tm0YYSBqKK59rs0Q0D1qNnxC3sQ+Dq5mNd8tCPtNuSYJDvTpC0
	QloWxERtTiQcc7j1oCMHvMzyaXWqMKwqixpibrV2WkPoi0HCRdJtOMyXKOqvc76ok62i
	v5hv6nl2QvwTkYSaM9k1Uv4xeG9cIgRZ+d62yym6gfCOlPiVAp/g68TaAyZVyKDXxESj
	cS3g==
X-Received: by 10.60.116.99 with SMTP id jv3mr3133420oeb.7.1368067820384;
	Wed, 08 May 2013 19:50:20 -0700 (PDT)
Received: from [192.168.1.78] (adsl-71-145-131-243.dsl.austtx.sbcglobal.net.
	[71.145.131.243])
	by mx.google.com with ESMTPSA id n5sm1424747obi.8.2013.05.08.19.50.19
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 08 May 2013 19:50:19 -0700 (PDT)
Message-ID: <518B0EE8.9070006@gmail.com>
Date: Wed, 08 May 2013 21:50:16 -0500
From: "Richard A. Sitze" <rsitze@gmail.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64;
	rv:17.0) Gecko/20130328 Thunderbird/17.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Would it be possible to have a version of grub with all of Vladmir
	Testov's patches
References: <BLU173-W456FB217AD898B98260C0FFDA40@phx.gbl>
In-Reply-To: <BLU173-W456FB217AD898B98260C0FFDA40@phx.gbl>
Content-Type: multipart/alternative;
	boundary="------------050704070703030501080806"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22a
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
X-List-Received-Date: Thu, 09 May 2013 02:50:27 -0000

This is a multi-part message in MIME format.
--------------050704070703030501080806
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

I'd be nice to have a version of Grub2 that will PXE boot over TFTP; I 
know there's a patch on the trunk.

Are there plans for a stable release of Grub2 with some defined set of 
new features along with bug patches?

-- Richard Sitze

On 5/8/2013 9:22 PM, Gerard Butler wrote:
> Whenever I've made themes for grub I always get asked to do certain 
> things which aren't possible with stock grub, but would be possible 
> with his patches applied that Vladmir Testov has written. I've watched 
> the discussion and know some have their bugs, but I think it'd be nice 
> to have a branch with these experimental theme features applied. I'm 
> not suggesting a fork or anything (as what BURG was), just a way for 
> people to have an easier way to play with those features, or some sort 
> of experimental theme package that can be applied easily by users. 
> Perhaps, there could even be a plugin of sorts that a user could just 
> easily install.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--------------050704070703030501080806
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta content="text/html; charset=ISO-8859-1"
      http-equiv="Content-Type">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <div class="moz-cite-prefix">I'd be nice to have a version of Grub2
      that will PXE boot over TFTP; I know there's a patch on the trunk.<br>
      <br>
      Are there plans for a stable release of Grub2 with some defined
      set of new features along with bug patches?<br>
      <pre class="moz-signature" cols="72">-- Richard Sitze

</pre>
      On 5/8/2013 9:22 PM, Gerard Butler wrote:<br>
    </div>
    <blockquote cite="mid:BLU173-W456FB217AD898B98260C0FFDA40@phx.gbl"
      type="cite">
      <style><!--
.hmmessage P
{
margin:0px;
padding:0px
}
body.hmmessage
{
font-size: 12pt;
font-family:Calibri
}
--></style>
      <div dir="ltr">Whenever I've made themes for grub I always get
        asked to do certain things which aren't possible with stock
        grub, but would be possible with his patches applied that
        Vladmir Testov has written. I've watched the discussion and know
        some have their bugs, but I think it'd be nice to have a branch
        with these experimental theme features applied. I'm not
        suggesting a fork or anything (as what BURG was), just a way for
        people to have an easier way to play with those features, or
        some sort of experimental theme package that can be applied
        easily by users. Perhaps, there could even be a plugin of sorts
        that a user could just easily install. </div>
      <br>
      <fieldset class="mimeAttachmentHeader"></fieldset>
      <br>
      <pre wrap="">_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------050704070703030501080806--

