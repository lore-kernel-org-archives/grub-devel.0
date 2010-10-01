Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1ghd-0005nO-T8
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 10:35:13 -0400
Received: from [140.186.70.92] (port=53574 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1gh5-0005fz-39
	for grub-devel@gnu.org; Fri, 01 Oct 2010 10:35:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1ggW-0007Ia-KH
	for grub-devel@gnu.org; Fri, 01 Oct 2010 10:34:37 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:52292)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1ggW-0007IP-F8
	for grub-devel@gnu.org; Fri, 01 Oct 2010 10:34:04 -0400
Received: by iwn33 with SMTP id 33so6065604iwn.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 07:34:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fWrTBMVYX5BIhKBBXbP5PwYJ6Dc6U8BJz+QOVFtqOfY=;
	b=x5tJph2MWqovUfwC+zaloS/yuc4qoxZc3wSRlaBb56oUHgrQZAe894kKC+WD4uenog
	QpK6OK+Qnd/xcGJuEyGDFc0b1RsGRYHRLncK9nX847AtDDP4/6XDpOai7FislhGaERhE
	sSW21bbH2bHRQdRT5/lL/e8aIcGOSHooDEIJs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=LF9JmDztdC8PSDdcBE/AErw5G9R7lN0tFmIyHfD7yEMslXexdTbqc2Tu+EbS/SCTFG
	zTSNyM1CDa3TL22EF9GLgL37sWqs/HoxYNh7KSDdfnE1dD+lLaHBD1fIaD02nEg3G9be
	FDfT+tAPcGKAsZyihQuQZ7xq2RWJKNNIWeEgU=
MIME-Version: 1.0
Received: by 10.231.10.135 with SMTP id p7mr5574823ibp.88.1285943642092; Fri,
	01 Oct 2010 07:34:02 -0700 (PDT)
Received: by 10.231.183.75 with HTTP; Fri, 1 Oct 2010 07:34:01 -0700 (PDT)
In-Reply-To: <AANLkTi=medbj2=Egu8d=2G4TTRaCwhCcMqpoX7B0Pj+z@mail.gmail.com>
References: <AANLkTinujimneCJbqm_zC_hY0wctJQZzF9BNigPybNfR@mail.gmail.com>
	<4CA5D0A0.70107@gmail.com>
	<AANLkTi=1VAu8n8ibJwb6aPiA0T+ogzVu8HFLcbcewJFu@mail.gmail.com>
	<AANLkTi=medbj2=Egu8d=2G4TTRaCwhCcMqpoX7B0Pj+z@mail.gmail.com>
Date: Fri, 1 Oct 2010 15:34:01 +0100
Message-ID: <AANLkTikgsyGkQXUqp3UZp5aYfgVL0WX0b0sUphLws4Nf@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: jpeg image does not show in background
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
X-List-Received-Date: Fri, 01 Oct 2010 14:35:11 -0000

2010/10/1 Piscium <groknok@gmail.com>:

> How to get the main development version (hopefully relatively solid)?
> I suppose with
> =A0 =A0bzr branch xxxx
> but what is xxxx?
>
> The wiki is not that clear. I found this, but am not sure if it is the
> best version:
> http://grub.enbug.org/ExperimentalBranch
>

OK, I found this in the wiki:
"GRUB 2 is actively developed. If you have problems with it, then
please try the current BZR version (the SVN repository will no longer
be updated) before reporting bugs. NOTE: The BZR repo doesn't support
source-browsing, so you'll need to get a copy of the repo with bzr
branch http://bzr.savannah.gnu.org/r/grub/trunk/grub. "

I guess this is what I need, but I only saw it now because it is
_above_ the "Development" heading.

Under that heading there is an item that says;
  Bazaar Repository
which points to
  https://savannah.gnu.org/bzr/?group=3Dgrub
And that is what I saw first.

So one suggestion to improve the wiki page is:
- Put the paragraph I quoted _under_ the  "Development" heading to
make it more prominent.
- Remove the link to https://savannah.gnu.org/bzr/?group=3Dgrub as I am
not sure it is helpful, or alternatively explain it better.

