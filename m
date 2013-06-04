Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UjwFO-0004wl-PX
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2013 14:46:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51387)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1UjwFI-0004wQ-OB
	for grub-devel@gnu.org; Tue, 04 Jun 2013 14:46:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1UjwFD-0004vV-Nf
	for grub-devel@gnu.org; Tue, 04 Jun 2013 14:46:12 -0400
Received: from mail-vc0-f178.google.com ([209.85.220.178]:39526)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1UjwFD-0004vJ-Jp
	for grub-devel@gnu.org; Tue, 04 Jun 2013 14:46:07 -0400
Received: by mail-vc0-f178.google.com with SMTP id id13so468723vcb.37
	for <grub-devel@gnu.org>; Tue, 04 Jun 2013 11:46:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=oeGmmzGZOIDpMHClKZRnakGvX+v/TgFjs6gddYjMOz0=;
	b=mxfH8Q3jnIXW/SolZOs8cIQ/YXDx9obTpWcr5Fk19VDRlXUQjXZaBUVUhUa4ZcRlkZ
	mASmaHznlcp05Gmvz+L4mSgx+tl9o3ViL3DtUj0wyQNUTankNZVN0P86kBWQI1pm1+zW
	J4KZO1CdDqHBD8cKkUbgPhnX2Afe+o4OrkF5GdTNyElSW8Zz834rusAadhZhADKg/D7c
	w3H4qiAejAmN4duGBneMp3HDtQVeHUMCl/+PVdJrBnTEKRF9BsKVoBtnR8xuPi+MEXsg
	APIRd1OqBrAsEl5iIxmzEeHmaXr84dMxcpUAKaWxC25pE4IHshH9uPKlXelUOcMAptov
	4n4g==
X-Received: by 10.52.170.19 with SMTP id ai19mr16104442vdc.25.1370371566516;
	Tue, 04 Jun 2013 11:46:06 -0700 (PDT)
Received: from [192.168.0.75] (cpe-70-123-200-41.satx.res.rr.com.
	[70.123.200.41])
	by mx.google.com with ESMTPSA id he3sm3411608vdb.11.2013.06.04.11.46.04
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 04 Jun 2013 11:46:05 -0700 (PDT)
Message-ID: <51AE35EB.4070002@gmail.com>
Date: Tue, 04 Jun 2013 13:46:03 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:13.0) Gecko/20120628 Firefox/13.0.1 SeaMonkey/2.10.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub2 designer's guide.
References: <3181593.Sj0CgDp6ml@icedphoenix>
	<D0999CBD-1133-444E-ADC2-A946C64E4695@oracle.com>
In-Reply-To: <D0999CBD-1133-444E-ADC2-A946C64E4695@oracle.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.220.178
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
X-List-Received-Date: Tue, 04 Jun 2013 18:46:17 -0000

Seth Goldberg wrote:
>
>
> On Jun 4, 2013, at 1:59 AM, Vladimir Testov <vladimir.testov@rosalab.ru> wrote:

>> I've completed the article I was working on.

>> http://wiki.rosalab.ru/en/index.php/Grub2_theme_/_designer%27s_guide
>>
>> Please, take a look.
>>
>
> Looks great! Thanks so much for putting this together. This should be
> included in the grub2 docs (or linked explicitly),

Do you mean like  http://www.gnu.org/software/grub/grub-documentation.html?

   -- Bruce



