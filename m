Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsYeC-0001qD-BX
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2013 08:55:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39077)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VsYe5-0001p9-9O
	for grub-devel@gnu.org; Mon, 16 Dec 2013 08:55:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VsYdz-0004s6-BD
	for grub-devel@gnu.org; Mon, 16 Dec 2013 08:55:41 -0500
Received: from mail-qe0-f53.google.com ([209.85.128.53]:60922)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VsYdy-0004ry-RN
	for grub-devel@gnu.org; Mon, 16 Dec 2013 08:55:35 -0500
Received: by mail-qe0-f53.google.com with SMTP id nc12so3779719qeb.26
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 05:55:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-disposition:user-agent;
	bh=IBwLl5KbmyXfNnpsOM4w5PMbpzyk2crKVEyPTbZQLv8=;
	b=cMlk2ggEN88HTK8Zp2L2gXJLPuAbetHigRJWa2icugtRQdRT27L2KQK96Pkbqa6lty
	7davDRFIPmaXwv6HStzwhZdHNOil1wmFbx7NtJnpy2abQqCv1uPzlY6GN4tfiB5UcfrP
	cCgt7nI2ld9I4KXkhP20VXj3A7nFtfn7ALlN8W+cnD9kHQm4K1wEoSMOdjpus+WnBKpb
	CJkAgBsoO4+jVTnw7mDdv8BkEzgc19ge11B92Dn3BQFrwFWIpmcGLioJ0V4DCF4qfxG9
	mxxQ6kF0SChPvYJ995SsvNwX6ZGZ3IkExpukkR+tvdk5eLUP9neTaSy/wXEcib1S3TIE
	vEPg==
X-Gm-Message-State: ALoCoQmI6C6ZRWH6/SU+1w2H0a4/Dd4rTwuAOiNHxpKUbzNAl3xcdpXy0XhJHj+wfRnGhtCM050I
X-Received: by 10.229.53.68 with SMTP id l4mr32388010qcg.21.1387202134328;
	Mon, 16 Dec 2013 05:55:34 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id o3sm4000554qak.5.2013.12.16.05.55.32
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 16 Dec 2013 05:55:33 -0800 (PST)
Date: Mon, 16 Dec 2013 14:55:51 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Subject: [PATCH] add arm64 UEFI Linux loader
Message-ID: <20131216135551.GV22356@rocoto.smurfnet.nu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.128.53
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
X-List-Received-Date: Mon, 16 Dec 2013 13:55:47 -0000

This loader supports booting using the UEFI stub method only.

Currently debugging an issue with using the load_image method,
so usurping the current GRUB image context instead.

