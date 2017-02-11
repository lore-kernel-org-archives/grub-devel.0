Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ccYwH-0003Ow-Oj
	for mharc-grub-devel@gnu.org; Sat, 11 Feb 2017 09:46:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55977)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ccYwF-0003NR-3V
	for grub-devel@gnu.org; Sat, 11 Feb 2017 09:46:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ccYwB-000300-5S
	for grub-devel@gnu.org; Sat, 11 Feb 2017 09:46:11 -0500
Received: from mail-lf0-x235.google.com ([2a00:1450:4010:c07::235]:34177)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ccYwA-0002zl-UN
	for grub-devel@gnu.org; Sat, 11 Feb 2017 09:46:07 -0500
Received: by mail-lf0-x235.google.com with SMTP id v186so34821492lfa.1
	for <grub-devel@gnu.org>; Sat, 11 Feb 2017 06:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=ANXJKjZBoctrDHMvqhxnKuqM+jvII5IU1uGbzob5Zj8=;
	b=ZSy5cN+PCYuaLQL6dXgR8krfXed4Qy3F/CSNNBhQujwZ0/QI35d85vN+5kmXBU34m8
	T/wQ0ioOgIqg3eEY/wvm0RPVCxmLICtNENOQtSKwMADXM8qkBhobQEeCuzT7rad4Si/9
	FwUbivwUDucLm8X3D/GEv9z7urZkR6lepvNToyhkxRi77wtw7xlpYT435V3xiBf9Tmx7
	My7ggpJDWQI5wD3D45gd4y4iHnbmy9nKqSgqMZW1KaoWEc8aBw3F1VU/LFWWVPe6drK3
	JVE7/n9wlkDF5O3lGmCh22UMvwoajvk/70rlapwt0itQjvPr++qO41anGnGcJanLWCvp
	zsWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=ANXJKjZBoctrDHMvqhxnKuqM+jvII5IU1uGbzob5Zj8=;
	b=NV0ajvryW4qNnUAa3SYd0bBgxElT7GPKWn/VH5tLGV9HqbPR4c0chLO0awtHY9tbYY
	xTyXvHZR7OZAs4rUmoK1Vh2bixqZ7FGeDAicHHQ7x2IDxeTCHGqSI7yajRWLrjuAGOxV
	cAXcZNbY7+jMS322A49dyQoIDGmiIELlLg/c/B4VlXIn9IXPtufcmYDOOAW4xTw94W2t
	9Bvb0NV8o6BvBhJ6rFR1PbN51RGu7JJIRWy3e/JaTAZQpIbFPcNJj9isFaNPRWNeLMuh
	IOvWZtOBC0V1Tf75a6REIYcDZz2xqJDC9dJE3qflfnt38ESy3tvrTquQ41fQ22S3BcTe
	Uapw==
X-Gm-Message-State: AMke39l6vuxt2ukG+nBAgO9/GWBP6PZzd1+5pT+ZBa1wN76HBL2z+xjt2IdYskiZjebBbw==
X-Received: by 10.25.136.8 with SMTP id k8mr3849168lfd.47.1486824365353;
	Sat, 11 Feb 2017 06:46:05 -0800 (PST)
Received: from [192.168.1.6] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129])
	by smtp.gmail.com with ESMTPSA id r18sm1359327lff.4.2017.02.11.06.46.04
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 11 Feb 2017 06:46:04 -0800 (PST)
Subject: Re: pvgrub2 legacy_configfile issues: /sbin/init exec error -8
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20170211135314.GY21587@bitfolk.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <ea0a82ac-4879-df9c-8f00-64901dd4dbd6@gmail.com>
Date: Sat, 11 Feb 2017 17:46:03 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <20170211135314.GY21587@bitfolk.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 11 Feb 2017 14:46:12 -0000

11.02.2017 16:53, Andy Smith пишет:
...
> 
> if search -s -f /grub/menu.lst ; then
>         set root=(xen/xvda,msdos1)
>         echo "Reading (${root})/grub/menu.lst"
>         read
>         legacy_configfile /grub/menu.lst
> fi
> ----------------------------------------------------------------------
> 
> Contents of /boot/grub/menu.lst in guest:
> 
> ----------------------------------------------------------------------
> default         0
> timeout         5
> color cyan/blue white/blue
> title           Debian GNU/Linux, kernel 3.16.0-4-amd64
> root            (hd0,0)
> kernel          /boot/vmlinuz-3.16.0-4-amd64 root=UUID=38420e46-6123-477d-ba23-baeba8ac0d59 ro 
> initrd          /boot/initrd.img-3.16.0-4-amd64
> ----------------------------------------------------------------------
> 

What happens if you load the same kernel manually in dom0?

linux /boot/vmlinuz ...
initrd /boot/initrd ...

(adjust paths and $root as needed)?


