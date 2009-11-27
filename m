Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDp44-0005bT-5P
	for mharc-grub-devel@gnu.org; Thu, 26 Nov 2009 19:52:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDp40-0005Y5-GP
	for grub-devel@gnu.org; Thu, 26 Nov 2009 19:51:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDp3v-0005RP-Fo
	for grub-devel@gnu.org; Thu, 26 Nov 2009 19:51:56 -0500
Received: from [199.232.76.173] (port=51754 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDp3v-0005R8-Bs
	for grub-devel@gnu.org; Thu, 26 Nov 2009 19:51:51 -0500
Received: from qw-out-1920.google.com ([74.125.92.149]:62067)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fangqq@gmail.com>) id 1NDp3u-0003f7-Ue
	for grub-devel@gnu.org; Thu, 26 Nov 2009 19:51:51 -0500
Received: by qw-out-1920.google.com with SMTP id 5so206153qwc.24
	for <grub-devel@gnu.org>; Thu, 26 Nov 2009 16:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=wlk7HPZU0mMmmsFi4mKGEf7rj/sEuTL9bCl6EmtNQqI=;
	b=WT30F6lDInGp/cKquhnHhvY5WjfK2G6PbL5yREbekBw+ZqLzSBDhR5SDe6+LzjQkCB
	q06cHiBHu7xfAUspQYrCU+3CXMOryMvib6APZ30v3M90dbPQVI9Ig6MQ2yjdPFtO+a9X
	SDRBBHIth7geiJOUvKxgPKQYZy6IQjrU5FDRQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=b9V7JUvNX437bV/vF4rw3lu6gy0PFczJMLFj0mD/7c0ee3lxn+up2qCxDsACGi1W/e
	QU6abc2KatcVWFJ2WejjSNSE8eRb6zDCr68PUMr2YAjqGhBRkMmUtSmp8+IGLzN3UvEn
	Jq6pGMMo+LptLbFdvrww6CbMItVZ4wpWjMuow=
Received: by 10.224.96.77 with SMTP id g13mr180409qan.305.1259283110175;
	Thu, 26 Nov 2009 16:51:50 -0800 (PST)
Received: from ?192.168.1.5? (c-65-96-156-243.hsd1.ma.comcast.net
	[65.96.156.243])
	by mx.google.com with ESMTPS id 20sm930306qyk.13.2009.11.26.16.51.48
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 26 Nov 2009 16:51:49 -0800 (PST)
Message-ID: <4B0F22A3.5000103@gmail.com>
Date: Thu, 26 Nov 2009 19:51:47 -0500
From: Qianqian Fang <fangqq@gmail.com>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B0E062F.6000000@gmail.com> <1259226689.2847.3.camel@fz.local>
	<4B0E9E51.4090803@gmail.com>
	<a5d587fb0911261414w45e90eacsd9dbf8241920a3a4@mail.gmail.com>
	<4B0F21C8.3@gmail.com>
In-Reply-To: <4B0F21C8.3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fonts for gfxmenu, help needed
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Nov 2009 00:51:56 -0000

Qianqian Fang wrote:
> ok, I think I am getting clear now. Grub can load pan-unicode
> (1-bit) bitmap fonts of various sizes. Grub needs 1) good bitmap
> fonts with CJK coverage (and possibility Latin) at multiple
> point sizes, 2) preferably with Song and Hei styles as well as
> 3) Han glyph CJK variant support.
>
> Personally, I would rank the likelihood of the above
> goals in 1>3>2. Basically, for #1, WQY Bitmap Song (xfonts-wqy
> in Debian/Ubuntu) is what you are looking for (together
> with GNU unifont).
>
> For #2,...
>
> For #3,...

sorry for the confusion on the numbering, when I say #2 or #3,
it refers to the likelihood sequence, i.e. #2 means
goal 3). and #3 means goal 2).




