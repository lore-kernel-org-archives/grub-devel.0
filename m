Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ex7p0-0002dq-6U
	for mharc-grub-devel@gnu.org; Sat, 17 Mar 2018 05:08:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53603)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <buo.ren.lin@gmail.com>) id 1ex7oy-0002dh-Nm
	for grub-devel@gnu.org; Sat, 17 Mar 2018 05:08:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <buo.ren.lin@gmail.com>) id 1ex7ov-0002wy-J4
	for grub-devel@gnu.org; Sat, 17 Mar 2018 05:08:12 -0400
Received: from mail-pg0-x22d.google.com ([2607:f8b0:400e:c05::22d]:33865)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <buo.ren.lin@gmail.com>)
	id 1ex7ov-0002wT-CB
	for grub-devel@gnu.org; Sat, 17 Mar 2018 05:08:09 -0400
Received: by mail-pg0-x22d.google.com with SMTP id m15so5031685pgc.1
	for <grub-devel@gnu.org>; Sat, 17 Mar 2018 02:08:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:mime-version
	:content-transfer-encoding;
	bh=xq5bPl+72HFrf7+Mqj6X1uGxhVPFPtAfudiSTYC0jwQ=;
	b=C7odQ5IrUZKeHpI6N1Q41i7CmeV+THguSYYBacCgBsTAeJiiQlhyPPt09x9Emd2svE
	t+x/nYU10w4zGFnQ7mlbQgqySOtt5n04nOVrlhETd3crfrqS1QVS/xT9xS264OoUR4b5
	pfr3yxgBvhxeb70rDBI3JIFxqsnbfypur4e1G8qaXfDuHm7JZRWETXdFRhBUED+v3Fmd
	q0R6yc7UuscXkAbehh7AEYp6oNRdxj6xeiRd4ABDYES3Zy071YMIw1vTJw5Bcs/2KZRN
	JOlLsKGnWUo/yYqIlGmZnL6VUfY5nNlzLuFsb5F0mr0aob5HA+lPO9t7r09BArYbyCr8
	DcQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:mime-version
	:content-transfer-encoding;
	bh=xq5bPl+72HFrf7+Mqj6X1uGxhVPFPtAfudiSTYC0jwQ=;
	b=J1pHwvEkuMwdGb8Dwj8aOQpVijBw1s+JwqUqxZMsrYPkZf/5oNTqPKUj3kGKLxieRB
	yu1zQpzrFwDLR17QfJ2xy5r7IirPnwMGGkhQ+3c+DNNHY0NYlXjwC8QZ9r4+sZxqS0gY
	zjHnNX6Jg76kCzesZ6ibyN0rWFtNtBNkLHoapNqNdVWKWOZsDg0yFMgWEjs/ZN6RhdtC
	SiBGNsQnBSk+JKOF9moWocYbu6SiFUqpy/t63vazuLQez2MVTykLoFa7ipMQ49QHwS99
	LNaLMjnCSmENOAXT/Me5ci+/xgyQ3QziQ/tOV0ZQuRtthNIHn1RGlEMF+1k/yJ/rf3rW
	G+YA==
X-Gm-Message-State: AElRT7F2xJInAfDXntGXgvK6pUBnWtBzG4Em20WXhnn/NJ+vIF8ux5dx
	k3P/7KlW8ns0zKVbSzkjqPOe1e/Q
X-Google-Smtp-Source: AG47ELvw441Gcdx5ySnhTO4biaya6xnn67E89QAXgbFxjX8r6g7oqvlgOjHzKTycUNif7n0Dzq6esA==
X-Received: by 10.99.101.198 with SMTP id z189mr3893643pgb.97.1521277687933;
	Sat, 17 Mar 2018 02:08:07 -0700 (PDT)
Received: from lin-buo-ren-ssd480.localnet
	(36-225-109-243.dynamic-ip.hinet.net. [36.225.109.243])
	by smtp.gmail.com with ESMTPSA id
	y14sm21722379pff.81.2018.03.17.02.08.06 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 17 Mar 2018 02:08:07 -0700 (PDT)
From: =?utf-8?B?5p6X5Y2a5LuB?= <buo.ren.lin@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] F2FS support
Date: Sat, 17 Mar 2018 17:08:05 +0800
Message-ID: <5123759.DvuYhMxLoT@lin-buo-ren-ssd480>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c05::22d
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
X-List-Received-Date: Sat, 17 Mar 2018 09:08:13 -0000

> "F2FS (Flash-Friendly File System) is flash-friendly file system which wa=
s=20
> merged into Linux kernel v3.8 in 2013.
> <stripped>

Any update on this patch?  F2FS really help much on my system's performance=
 on=20
a dirt-cheap flash storage key.

=E6=9E=97=E5=8D=9A=E4=BB=81(Buo-ren, Lin)
Buo.Ren.Lin@gmail.com



