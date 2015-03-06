Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YTj5I-0004wA-Kq
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2015 22:37:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60016)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YTj5F-0004sx-W6
	for grub-devel@gnu.org; Thu, 05 Mar 2015 22:37:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YTj5C-0005qy-Qe
	for grub-devel@gnu.org; Thu, 05 Mar 2015 22:37:53 -0500
Received: from mail-lb0-x231.google.com ([2a00:1450:4010:c04::231]:33759)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YTj5C-0005ql-Ih
	for grub-devel@gnu.org; Thu, 05 Mar 2015 22:37:50 -0500
Received: by lbdu14 with SMTP id u14so33953222lbd.0
	for <grub-devel@gnu.org>; Thu, 05 Mar 2015 19:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=xxUcwpTahMzBvJxy7ztqVaj3abz5yJB41nIbs7HZV/k=;
	b=yt++3z4e9CD96RG+STeddfV6K4cfI9Z0WkfrQwDO7+o5SoVNDUfufoDUslcc3qu/6X
	xJLZDKxfbpQTv5WQv9q/m5EaQszZGl1+QqJTqPLxmRdBwakP8z5MPc1ybLriRiYDj81m
	frBXm9CroHpbKTTgq+sEGBeN7p8XrHYcWofOnBOZCHihdJ4Z5AN9QobDygWM1vTlXMy/
	sBqSxgE/oq1RZg5vZRt9umDRHT8IDRca72jdl1etH3ra7ELn4ZY0d5NzeWaz92kjMkOp
	GGW3MzfPGV/bTl4IlVA4uqbNg3YY2wp8eVojxN40mX8zC2HVQWSJ07vzMy1oXJltfIhY
	llpA==
X-Received: by 10.112.181.231 with SMTP id dz7mr10431432lbc.47.1425613069760; 
	Thu, 05 Mar 2015 19:37:49 -0800 (PST)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	wt7sm1570342lbb.24.2015.03.05.19.37.46
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 05 Mar 2015 19:37:48 -0800 (PST)
Date: Fri, 6 Mar 2015 06:37:45 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Jonathan McCune <jonmccune@google.com>
Subject: Re: selecting the right python to use
Message-ID: <20150306063745.7284e743@opensuse.site>
In-Reply-To: <CADtfRCVbu=EtAVSKR0_Zb1yzz0f=HNFv+jsW=BOQ9hnmewGU7A@mail.gmail.com>
References: <CADtfRCVbu=EtAVSKR0_Zb1yzz0f=HNFv+jsW=BOQ9hnmewGU7A@mail.gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::231
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 06 Mar 2015 03:37:55 -0000

=D0=92 Thu, 5 Mar 2015 14:27:18 -0800
Jonathan McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Some installations have several python versions installed. This patch
> allows the user to choose which one to use by setting $PYTHON, otherwise =
it
> falls back to 'python'.
>=20

Why is it wrong? What is the problem in this case?

> Signed-off-by: Jon McCune <jonmccune@google.com>
>=20
> Thanks,
> -Jon


