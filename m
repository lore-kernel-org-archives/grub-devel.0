Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MsGdq-0002fL-DM
	for mharc-grub-devel@gnu.org; Mon, 28 Sep 2009 09:51:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MsGdo-0002fF-Qn
	for grub-devel@gnu.org; Mon, 28 Sep 2009 09:51:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MsGdj-0002f3-EG
	for grub-devel@gnu.org; Mon, 28 Sep 2009 09:51:47 -0400
Received: from [199.232.76.173] (port=50418 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MsGdj-0002f0-8w
	for grub-devel@gnu.org; Mon, 28 Sep 2009 09:51:43 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:41711)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ubuntu1user@gmail.com>) id 1MsGdi-0004pX-9M
	for grub-devel@gnu.org; Mon, 28 Sep 2009 09:51:42 -0400
Received: by pzk11 with SMTP id 11so2198817pzk.14
	for <grub-devel@gnu.org>; Mon, 28 Sep 2009 06:51:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type:content-transfer-encoding;
	bh=wBuALFzUeUvdhnYeUn5NOs9yF1MNzlwQkyqLuQm8Xn0=;
	b=mVUs1Ksw1PYkr7jHP8l1geR5Qe7GJkeU+a7mWP4vNFUZkoI8mKkAwfoxiNXBWbyJIY
	t9IvEpC+1dvFHDcEWiWjHz+zG9Sfu2XRyxghtHI4CYKwAdWViKmdnX3PJOcAYlLAc0c7
	qUfmwRWanbW9N32wkdPUxjs6N1YXFlqneIfio=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type
	:content-transfer-encoding;
	b=gK4lShbo8O5vxKX/uLY2yNDXLQ8ZTkiij7fKvJDDtCeVKBesqg4t/zl0/RpWdyIFCo
	5dXw1YnymK0MBp6kdmy83TU4t3vs390bAhrxXD7EnhIA5xVjVXrMfmdxmwkIO4Xy+EAT
	frdY4Em6RgiSb2PhMMRoDtVIJ4QSK9tqR1SB0=
Received: by 10.114.165.18 with SMTP id n18mr5906026wae.154.1254145901497;
	Mon, 28 Sep 2009 06:51:41 -0700 (PDT)
Received: from ?192.168.1.101? (or-71-53-71-107.dhcp.embarqhsd.net
	[71.53.71.107])
	by mx.google.com with ESMTPS id 21sm291147pzk.11.2009.09.28.06.51.40
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 28 Sep 2009 06:51:40 -0700 (PDT)
Message-ID: <4AC0BF75.3050009@gmail.com>
Date: Mon, 28 Sep 2009 06:51:49 -0700
From: Dean Loros <ubuntu1user@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.1.4pre) Gecko/20090927 Shredder/3.0pre
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4ac08697.aa53f10a.0da9.fffff585SMTPIN_ADDED@mx.google.com>
In-Reply-To: <4ac08697.aa53f10a.0da9.fffff585SMTPIN_ADDED@mx.google.com>
X-Enigmail-Version: 0.96a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Mon, 28 Sep 2009 13:51:48 -0000

I see that this mornings updates bring a update to Grub2, grub-common &
grub-pc. Colin, has the patch been included with those updates?

Information for Vladimir & Colin:
>
> Results of set:
>
> sh:grub> set
> ?=0
> color_highlight=magenta/black       *(custom colour to match grub image)*
> color_normal=red/black       *(same comment)*
> default=0
> gfxmode=640x480
> pager=
> prefix=(UUID=fc1446a5-94e9-40f8-9ebb-2442107fc13c)/boot/grub
> root=hd2,2
>
>   

With my patch (UUID=...) is eliminated. So someone of us three failed to
propagate the change

> > I can verify that I am using Colin's PPA versions of grub2, grub-pc &
> > grub-common.
> > Time to menu is constant @ 3 1/2 minutes--there is a additional 30sec
> > after the booting kernel is selected.
> >
> > Dean Loros
> > autocrosser at ubuntuforums
> >
>   

-- 
Dean Loros
autocrosser at ubuntuforums.org
Performance by Design Ltd.



