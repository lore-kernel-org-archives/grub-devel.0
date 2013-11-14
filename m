Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VgynX-0002Hf-9k
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2013 10:25:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36960)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VgynP-0002HS-T8
	for grub-devel@gnu.org; Thu, 14 Nov 2013 10:25:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VgynL-0000AZ-4o
	for grub-devel@gnu.org; Thu, 14 Nov 2013 10:25:27 -0500
Received: from mail-we0-f174.google.com ([74.125.82.174]:57700)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VgynK-00009T-Ua
	for grub-devel@gnu.org; Thu, 14 Nov 2013 10:25:23 -0500
Received: by mail-we0-f174.google.com with SMTP id t61so2162146wes.33
	for <grub-devel@gnu.org>; Thu, 14 Nov 2013 07:25:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=gUeYRnmQkrh7A30kFQulZL6/P7/U9TFW77dLItjqnTo=;
	b=QGbjmlojYglobeFjOBwc9B5yJP0qO71KgZzQPSVg/bR4bHD/NCiqzqu01h5+Dvxz6x
	Q5Pg0kGu+ZjYrcYvQ602HQXKPbWBWE5EMIMku6P3HPngXoqdhHehewseQTpUSLBLgGzH
	Lm25veVUqassq7Yoj+tUtW2UEkKNQspU5jyDy2nIn/BKHjvkTkZ5RZWcYaOCyLG/kgwB
	ZUzPkvzYe3tWECa0XslUJmBB/6T/ichLo4QEMNzcwhFipV3pLNsJv3D7pCCDDVQ+5h36
	yrG59t/YvegX/Sp9DWlc9lzLoeYM7LNX2Fppjj3bfSWB62pTxMlf0oOR00xwqwWPGWzM
	njJA==
X-Gm-Message-State: ALoCoQlq34qx0/275fRqncdBf8lnyV9d1K/dwp4jlTnpeqs/WqP6yGcBSrzNJxKmBp0exZK5KWJw
X-Received: by 10.180.77.34 with SMTP id p2mr3320054wiw.59.1384442721543;
	Thu, 14 Nov 2013 07:25:21 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id v45sm515288eef.11.2013.11.14.07.25.19
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Thu, 14 Nov 2013 07:25:20 -0800 (PST)
Date: Thu, 14 Nov 2013 16:25:32 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] New port to arm64-efi
Message-ID: <20131114152532.GG13408@rocoto.smurfnet.nu>
References: <1384432539-7696-1-git-send-email-leif.lindholm@linaro.org>
	<5284DA4C.9060003@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5284DA4C.9060003@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.174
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
X-List-Received-Date: Thu, 14 Nov 2013 15:25:33 -0000

On Thu, Nov 14, 2013 at 03:12:28PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> > It depends on Vladimir's __ctz[sd]i2 implementation, without which
> > grub-mkimage will fail with a "missing symbol" error.
> > 
> I haven't seen ctz? Is it not needed after all or do you use my patch?

Apologies for lack of clarity - yes, I put your patch in my tree.

Also - I have now moved to a new repo (based on a clean clone of git
rather than the old one which was checked out using git-bzr):
	git://git.linaro.org/arm/uefi/grub.git - topic-arm64-efi
or
	https://git.linaro.org/gitweb?p=arm/uefi/grub.git

The arm64-efi support lives in there as 4 separate patches, but I
wasn't sure that was useful for sending to the list.

/
    Leif

