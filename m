Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYdLk-0000Ni-G2
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2016 12:35:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34018)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYdLi-0000NX-5S
	for grub-devel@gnu.org; Wed, 24 Feb 2016 12:35:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYdLd-0001cK-C0
	for grub-devel@gnu.org; Wed, 24 Feb 2016 12:35:41 -0500
Received: from mail-lb0-x22a.google.com ([2a00:1450:4010:c04::22a]:35271)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYdLd-0001bu-0I
	for grub-devel@gnu.org; Wed, 24 Feb 2016 12:35:37 -0500
Received: by mail-lb0-x22a.google.com with SMTP id bc4so14603254lbc.2
	for <grub-devel@gnu.org>; Wed, 24 Feb 2016 09:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:cc:from:subject:message-id:date:user-agent:mime-version
	:content-type:content-transfer-encoding;
	bh=a9isHr/k75JxZKxGDC1Vy7RI+stTG+Cr47OLCayauF0=;
	b=VRhz7mQwtIzfeoHluHaFJgEg5nbr5D3mqW8E0kdvYL3o+3pOucY3cTIyOF79WuBu8D
	I2EmhKJjKTM+Id4iyRCrEn6ycTMh3Zwe7P/WfoGM8G/5pJE5jxmMwktP8G6SGoYIlKOy
	1Z5+XdU7oZKJZuP6KnCKMqdji+gIZ1Hjmlhm5laHBBXJsLaVRL+xyKdEW+q3ik9EWBvX
	VGWR/wottbr4QqUKgpcn9t1tWh/09OXhuTEvuKPCmVrhLkM/Z7bqTQkkwM9fhO7ct9cr
	0NzBYgQe7UKRJXgNwOMt8VZ9G+kH44WyaLxGlcrrlprMA6OfZSF2JghcDsT8CNwvup2O
	4+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:to:cc:from:subject:message-id:date:user-agent
	:mime-version:content-type:content-transfer-encoding;
	bh=a9isHr/k75JxZKxGDC1Vy7RI+stTG+Cr47OLCayauF0=;
	b=RAfxcAKZbJuwchcjMoOZY2FN1xoUTH9phkAo8xiGfcjK1tvuBPrB0wqjgoyHHpd+b/
	VaMFKVPr8zzcx/WKQTawq5D/vLf3vsgWxf3tnNRBkdZhLUMtBMR1Hv2WCB8+ioE0iwEP
	vtxBAHVepFmuJeBk6MtV8PlVTeuzfu6oc/RhuikhgjHf+gNF2rbDYNbYANkggMeMy+OQ
	Lq0RI5AKW+aE4AYYoYEtnG12p477/70TSvuHnvzHBpPW9DBEMiyud0Wo8P9ld/3Fz/E5
	k7SJz86W9szmEoPlWe3CuTIlcApC14tJqTybIGqoneivDyeZWIDJ/K/tUMa9wwMU50fP
	szKQ==
X-Gm-Message-State: AG10YOS5CjvGVWRzm+jmfSAtUOO/qxoDLPgXrNMmdHXe0G46vW/A4x4RXELBcfCfJvfDzg==
X-Received: by 10.112.173.202 with SMTP id bm10mr11861501lbc.17.1456335335818; 
	Wed, 24 Feb 2016 09:35:35 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id s75sm524507lfd.38.2016.02.24.09.35.34
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 24 Feb 2016 09:35:34 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: OBP available region patch fails with clang
X-Enigmail-Draft-Status: N1110
Message-ID: <56CDE9E5.5060408@gmail.com>
Date: Wed, 24 Feb 2016 20:35:33 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::22a
Cc: "daniel.kiper@oracle.com" <daniel.kiper@oracle.com>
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
X-List-Received-Date: Wed, 24 Feb 2016 17:35:43 -0000

kern/ieee1275/mmap.c:52:22: error: comparison of integers of different
signs: 'grub_ssize_t'
      (aka 'int') and 'unsigned int' [-Werror,-Wsign-compare]
  if (available_size > sizeof (available))
      ~~~~~~~~~~~~~~ ^ ~~~~~~~~~~~~~~~~~~
1 error generated.

While we can of course cast to (grub_ssize_t) sizeof (available) -
should not we check for available_size < 0 as well?


