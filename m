Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIjFt-000241-QU
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 14:35:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45923)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1YIjFq-00023X-G2
	for grub-devel@gnu.org; Tue, 03 Feb 2015 14:35:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1YIjFn-0005nE-3a
	for grub-devel@gnu.org; Tue, 03 Feb 2015 14:35:22 -0500
Received: from mail-yh0-f42.google.com ([209.85.213.42]:54090)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1YIjFn-0005nA-0d
	for grub-devel@gnu.org; Tue, 03 Feb 2015 14:35:19 -0500
Received: by mail-yh0-f42.google.com with SMTP id a41so19398792yho.1
	for <grub-devel@gnu.org>; Tue, 03 Feb 2015 11:35:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:sender:date:message-id:subject:from
	:to:content-type;
	bh=kgGsvKOmkOjz5qmhZeZ76etu06Jkox9M0VLG5gdYknA=;
	b=ImWlSj5g6vqkOy0AhDAkwbV0TR2mgTkmskpscoYB5COJ//WhG+sX6qLM54sd19wfRO
	QAz7/EiJxLVv4pLB7ADETTQS4AVNAPv+ton9vtEmqG1JDGZqVgKxSN0P2XmYkWHgbrzz
	QdhgRgUbSoNWg24byuA9uo2lvsuGTdnAcjp9Zxm/szzgMoKjucFkz3vwQvsGg5bgAH34
	rXUOgmb206x8hwMl24YntoSnuYFI7hcUAHuVP4F5kmCNQ57pcjLBxoERocnnaHJ9Oes8
	IiYujrP2DwvqybihDIqbpKln1Wzbj7oMuKWsWOj7BgtT6h1Chh+bUNMZld61PrLFfN+Q
	GsuA==
X-Gm-Message-State: ALoCoQnLPL2RiX9GEjXkv6E7u+7+OYLqVNAeUV939UgKIsNVm8v1EnFE7WkjYPPv33nNYd3aUTEO
MIME-Version: 1.0
X-Received: by 10.236.231.49 with SMTP id k47mr10797453yhq.86.1422992117947;
	Tue, 03 Feb 2015 11:35:17 -0800 (PST)
Sender: chris@colorremedies.com
Received: by 10.170.203.197 with HTTP; Tue, 3 Feb 2015 11:35:17 -0800 (PST)
X-Originating-IP: [75.70.18.61]
Date: Tue, 3 Feb 2015 12:35:17 -0700
X-Google-Sender-Auth: RPT_YQAm2Jx9JBsTaWQ6_jEKvqM
Message-ID: <CAJCQCtTaNEVvxSZ7gXHMXAv4+mPERJCNzTrp6dYCSHi6D5LhbQ@mail.gmail.com>
Subject: grub-install no bootsector
From: Chris Murphy <lists@colorremedies.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.42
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
X-List-Received-Date: Tue, 03 Feb 2015 19:35:23 -0000

Are these two equivalent, or identical? And if so, which is preferred?

grub2-install --no-bootsector <dev>
grub2-install --grub-setup=/bin/true <dev>

Thanks,

-- 
Chris Murphy

