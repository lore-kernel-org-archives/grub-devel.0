Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZdor-0007zP-82
	for mharc-grub-devel@gnu.org; Sat, 27 Feb 2016 07:17:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50339)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZdoo-0007yr-5t
	for grub-devel@gnu.org; Sat, 27 Feb 2016 07:17:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZdok-00072y-VL
	for grub-devel@gnu.org; Sat, 27 Feb 2016 07:17:54 -0500
Received: from mail-lb0-x232.google.com ([2a00:1450:4010:c04::232]:34332)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZdok-00072k-MX
	for grub-devel@gnu.org; Sat, 27 Feb 2016 07:17:50 -0500
Received: by mail-lb0-x232.google.com with SMTP id of3so59042633lbc.1
	for <grub-devel@gnu.org>; Sat, 27 Feb 2016 04:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=me3dS4KhKumtWwTXl1ahmJnPZIeUubCyYRqPWi48U2A=;
	b=OZJ3m/MlemM0L1RfBYp21P7KJYbwdej4e4PrKijFldZ/1vBJGZLTzFhugt+NWXRtFM
	2F8yP682OAZzPXpJ4vq6augw4x8AW9FldH+RVeTt/JVav05KwGXwVc001IIJjOOf9NCz
	c9M/A6hyd4QEWk24aEs12IwrgmR9x4Kqit6zRiv82DKCA6rRd+nPHOg6Yon9qnQ7QOPo
	Yu3LJzxOEFr7d1pc6BdZyF4H9UZVcPRS+xUxS0S9EnXiW2sumk5l22arb+LB0vHiFMgM
	JdYcHG1+qESJOvf0vKNxANXzypciT+0P+6zkjaLWybaof5jUIifPxkHghoo8126ysg0b
	36bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=me3dS4KhKumtWwTXl1ahmJnPZIeUubCyYRqPWi48U2A=;
	b=SN0IUhjxCc6OStZ0kf8q9v1QV3GNLp8cXP973qOnGE6e9KAJU7TMilzEiRB4kePSHk
	aIBdZxKweFBsAIlHMJI3ZLuvmoD3YwNBBAIKPIrpmhN9nqTEUGLAeHamtMmS5sIc1yq4
	WR32+ZMlXC0TzEliacdNPQgEe3x7P3wEwfdaktSDuqzJOwk0nNyodJxVgx7rpxVhrH9r
	1mWWK2bAEeHzmSoFe2znrGHxVC0DiTOt0ou17DbmP4gbRYsmsuMWQRhliEc65IiudIsX
	S6l5a5pZjNcgbtMh8xJdffrGZcgbDqlYBgFmZeAJE4/bI7weLs5hvPxMXXzOXH457u+0
	vzzA==
X-Gm-Message-State: AD7BkJJ2v7FqgZOEugtChyWZPVNDsr+CMk4Eoo0Foe766mgGOhCieoQStkmOmvbxBLMdEQ==
X-Received: by 10.112.140.41 with SMTP id rd9mr2375274lbb.138.1456575469911;
	Sat, 27 Feb 2016 04:17:49 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id d11sm810544lfe.1.2016.02.27.04.17.48
	for <grub-devel@gnu.org> (version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 27 Feb 2016 04:17:48 -0800 (PST)
Subject: Re: EFI compile error in master
To: grub-devel@gnu.org
References: <20160227082039.GA5821@aepfle.de>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56D193EB.6090503@gmail.com>
Date: Sat, 27 Feb 2016 15:17:47 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <20160227082039.GA5821@aepfle.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::232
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
X-List-Received-Date: Sat, 27 Feb 2016 12:17:55 -0000

27.02.2016 11:20, Olaf Hering пишет:
> Between 15dfea8 and b00e4c2 a compile error was introduced:
> 
> [  384s] ../../grub2-src/grub-core/disk/efi/efidisk.c:551:80: error: macro "N_" passed 2 arguments, but takes just 1
> [  384s] ../../grub2-src/grub-core/disk/efi/efidisk.c: In function 'grub_efidisk_read':
> [  384s] ../../grub2-src/grub-core/disk/efi/efidisk.c:551: error: 'N_' undeclared (first use in this function)
> [  384s] ../../grub2-src/grub-core/disk/efi/efidisk.c:551: error: (Each undeclared identifier is reported only once
> [  384s] ../../grub2-src/grub-core/disk/efi/efidisk.c:551: error: for each function it appears in.)
> [  384s] ../../grub2-src/grub-core/disk/efi/efidisk.c:574:80: error: macro "N_" passed 2 arguments, but takes just 1
> [  384s] ../../grub2-src/grub-core/disk/efi/efidisk.c: In function 'grub_efidisk_write':
> [  384s] ../../grub2-src/grub-core/disk/efi/efidisk.c:574: error: 'N_' undeclared (first use in this function)
> [  384s] make[3]: *** [disk/efi/kernel_exec-efidisk.o] Error 1

Fixed. Sorry.

