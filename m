Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1akkaL-0006LZ-Pw
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2016 23:44:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49225)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1akkaJ-0006LR-8M
	for grub-devel@gnu.org; Mon, 28 Mar 2016 23:44:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1akkaG-0004nd-39
	for grub-devel@gnu.org; Mon, 28 Mar 2016 23:44:51 -0400
Received: from mail-lb0-x235.google.com ([2a00:1450:4010:c04::235]:36724)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1akkaF-0004mO-R0
	for grub-devel@gnu.org; Mon, 28 Mar 2016 23:44:48 -0400
Received: by mail-lb0-x235.google.com with SMTP id qe11so2082668lbc.3
	for <grub-devel@gnu.org>; Mon, 28 Mar 2016 20:44:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=CdMgUv/1uN6qaxQlt/Dsb6k7F79p+rM+/MjCvJgUu1g=;
	b=OHel8xUZyjK4GRiJhhLHwCEWQ0NupfUnZsiCpBrVX99UoVcDhGsbo3Eh9eT6D+Q6hJ
	d6QUNuc88gXhuM7R24q2JtUCu15BUFWiN89wE4nvrpy7395D6tJvS0gqELdKSeu7vTqi
	SC6Zij4PbJGp+m8230ufu/mMHWlm3Q8I9nU6UVsWfPKxES2dbWyJB9fVLRPEFsYMJr3o
	H3F2QWg5umEPIH5A4Y/RSi9TcLrdIH9KfK7wBc0KMx9HCYWc/J4nu+60m8ooNiHdptGm
	SYkEVYJLCoRx8rWppIwAsWOPNDD/bd/8+pLGeo8F7UDoHbn0RFn0TSvI7sKIqU8Iw63x
	k5HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=CdMgUv/1uN6qaxQlt/Dsb6k7F79p+rM+/MjCvJgUu1g=;
	b=L/Un4UYFhChpjcjUeoVfrp5uZ+MpTVtaqRC7Y83OB1AV+5+Cag4nJrjwSdzNEzEc86
	kO0g6WXbpnRlW8jXJv7xm8U3gK+p7pRQLd61uDDI2NeTL4t5YJ/kz5tnUQn98Y+48Sjb
	0TqE6Or9S0mw12KBR0JoqG9w5iJyLRgryb2XUEEshduQYTaHnBADpKG+jNb+nSxkMbM9
	vUlSR7jI1prJUXZzTNitDU5D5JjWp1DOO90ADSXIhtmOPvyyx3WCDxANihKI/L7Co6sQ
	0jPgMsTUx2JrUDJoGkIqkpZIrB98F3eglBbEsk8txQU6i0sVVmS1B/Kc2CYB2JTPK17h
	mIMg==
X-Gm-Message-State: AD7BkJI59YBYS4YrBO4P6BBqmnSUjvEB6m2hYClrchgQYIYwvut003UhUsfgf6SB7VHZJQ==
X-Received: by 10.112.157.105 with SMTP id wl9mr11450552lbb.137.1459223086682; 
	Mon, 28 Mar 2016 20:44:46 -0700 (PDT)
Received: from [192.168.1.42] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159]) by smtp.gmail.com with ESMTPSA id
	s75sm5211709lfs.21.2016.03.28.20.44.45 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 28 Mar 2016 20:44:45 -0700 (PDT)
Subject: Re: build error - grub_crypto_get_random in xnu
To: grub-devel@gnu.org
References: <94D0CD8314A33A4D9D801C0FE68B40295C389D6A@G9W0745.americas.hpqcorp.net>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56F9FA2D.5040802@gmail.com>
Date: Tue, 29 Mar 2016 06:44:45 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.6.0
MIME-Version: 1.0
In-Reply-To: <94D0CD8314A33A4D9D801C0FE68B40295C389D6A@G9W0745.americas.hpqcorp.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::235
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
X-List-Received-Date: Tue, 29 Mar 2016 03:44:52 -0000

28.03.2016 23:00, Elliott, Robert (Persistent Memory) пишет:
> After patch 22aa31bcc33, I get this build error:
> 
> mv syminfo.lst.new syminfo.lst
> cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm -f moddep.lst; exit 1)
> grub_crypto_get_random in xnu is not defined
> Makefile:42418: recipe for target 'moddep.lst' failed
> make[3]: *** [moddep.lst] Error 1
> make[3]: Leaving directory '/home/xyz/sw/grub/grub-core'
> 
> 

Please make clean checkout or at least re-run autogen.sh. I routinely
build current master.

