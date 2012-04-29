Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOYow-0006Oq-Ic
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 14:26:06 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40147)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOYou-0006Og-3i
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:26:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOYos-0007Dw-6l
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:26:03 -0400
Received: from mail-qa0-f41.google.com ([209.85.216.41]:50549)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOYos-0007Dk-0a
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:26:02 -0400
Received: by qabg27 with SMTP id g27so1312171qab.0
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 11:26:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=kDmxC9utfE74JwYdAawx5ojDpdvj0TLEglnSRltKEOI=;
	b=hSS9NoVbr7+dxE2MhdFmxNNP2pK5x4z0yZKUNA3ZpQusSEedlGrZ2stQnU9W/bCoT4
	fFPe03Y4MaZpn1w2T3Z5okqlpSThZkXUI+JwriMWCciYcQQPLZaaEHITTYTy8Nj9/9LJ
	07H2UFPoGzI2pEfM+sVpMc5xXiiksHxNkZWf9xPaywPHjhGKibayVrvcGZFiOpZCi/Dn
	2VIPYQJ+1zbnNkiWP+MC8np/0tebsLlq2zWg6OVeAGihcgzzqaG2lU6cICZimtUUr7wl
	S0V9QkPkFdnflR/bNdVC55MngfIWRHOawxTmxmf7efpAyFgp4rA+SvxTSgf8yXAExFbJ
	J8XA==
MIME-Version: 1.0
Received: by 10.224.72.204 with SMTP id n12mr7770733qaj.89.1335723960329; Sun,
	29 Apr 2012 11:26:00 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Sun, 29 Apr 2012 11:26:00 -0700 (PDT)
In-Reply-To: <4F9D6D77.6090604@gmail.com>
References: <CAF-6-Q1eTKB3+fVS2aLeCqTozmzib0m1siHqDzr_NBV7hy8Ssg@mail.gmail.com>
	<4F9D6D77.6090604@gmail.com>
Date: Mon, 30 Apr 2012 02:26:00 +0800
Message-ID: <CAF-6-Q10CVuCyw=5U=M2vfkCavifaTOR5_-jTfv8RNx2NMQogA@mail.gmail.com>
Subject: Re: [PATCH] bug fix for bootp
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.41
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
X-List-Received-Date: Sun, 29 Apr 2012 18:26:05 -0000

Hi,

It should be ok, since it's inside	FOR_NET_NETWORK_LEVEL_INTERFACES
(inf) loop and compare inf->hwaddress.mac to the current dhcp response
packet.

2012/4/30 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 29.04.2012 06:17, Bean wrote:
>> Hi,
>>
>> DHCP offer can use multicast address, so instead of comparing the
>> target address, we should compare the mac field in the dhcp packet.
> Could you adjust this patch to the fact that there may be several
> simultaneous bootp active requests from GRUB for different MAC addresses?
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Best wishes
Bean

