Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJ9Ft-0007Nf-Uu
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 02:52:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52450)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1mJ9Fp-0007NS-Ry
 for grub-devel@gnu.org; Thu, 26 Aug 2021 02:52:49 -0400
Received: from mout.gmx.net ([212.227.17.21]:47555)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1mJ9Fn-0007EV-NI
 for grub-devel@gnu.org; Thu, 26 Aug 2021 02:52:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1629960766;
 bh=swSFzCcaZUcAyVhHIFX6dZ8opmnamywH+fNWcU5lYxg=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
 b=VPJw0AsnBkivZVKYdvbDgCKKfNUYiXoMMzlJpdHdWNh4s4tPl2h26S8Hl46gFVkfL
 L7QrZ9gqsaME9nC+/caKaXSN3CT1BfD+9XKvow/LRGUlhb0tdiP/iFjLs5eLROyv84
 GZ1p6oNWor7uvnCu0+1AIWsJnutShIMJp5fYrbDY=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([84.179.233.243]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MhD6g-1mwJYN3iKY-00eHyV for <grub-devel@gnu.org>; Thu, 26 Aug 2021 08:52:45
 +0200
Date: Thu, 26 Aug 2021 08:53:31 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/8] tests: Make sure LANG is set properly for
 iso9660_test
Content-Type: text/plain; charset="utf-8"
Cc: development@efficientek.com
References: <20210825144909.25959b8a@crass-HP-ZBook-15-G2>
In-Reply-To: <20210825144909.25959b8a@crass-HP-ZBook-15-G2>
Message-Id: <25689360845655887275@scdbackup.webframe.org>
X-Provags-ID: V03:K1:q50y83XHRTlsMlHnPGOs77ajD7wsxaahBL3TSMOt/5u4a2/Em7m
 8yGT4NYBaSapq/9xPz+JWzs0R0zVxVK7/EN5/nE9n1VvfJwrsakePJ+CUadpYv32egfnc84
 kQE+BXO+8FliJnFUbi8Uka1i2nOSFwENEMN63jLC9Wyp8pSxRv4pnS1Edaka23hvTh4lQ9w
 85L47K5m5qm5lKu0H32ZQ==
X-UI-Out-Filterresults: notjunk:1;V03:K0:d3SUNMCTFBk=:xsIanBpWlVak1q099/MAuV
 IxhDrR4mvDVyZu8HnIgzUHx6sv1UMTKqUeX8+BBrpK1VRaaYnn0H+j9+p+5jmC4zMTfFkQfsc
 px6BqbsQ1q1pUq6aLP0AbmZYFSgyI+DNMYYbu88wJ5z+vw9f0kX3tgSaz4MluMB3NzO25GKQc
 O/GRzd7btWf/t8uI+b8z4LTkjdPB5usNQ5zXzVYUikTyu1yB861Fkrc4iRZ58XVQ+vVjvV2VQ
 QrBtf5Fc44arRLHR8VlUxKp9hEW94N+Udp1VvLRvwuR2QePERKeJhxlniE9+vrzriDvQyofzb
 9Nysh677XudmsyPQd2587POYPoWF+ksU1BTI4lIz9IcEgIiTn4Tqsar4bZyGgiQFvLv0gT9qu
 1CeFhRuUfQOgDjQWKpWV/Bcd1YsrWS9G2PvVIL1IP2lZdK9tGpr3fRtDXLircN3AA6dZ648XT
 8n5XNr44OCbi3aPwvAsQ0hm1uEHd8LDYpIDc80lCC4whg0hDfN9G2s3dvmsvXj3MRwWOGmN8b
 7QDSh03yVH4IvhZWCJFEzlaNIXqmnlUqCXmORGGEzTZ9+AGkMiSBSPSQVyJ096MddSoQnLzr1
 yWEcvDw5oG71S6g9cd615gb4C1UmNJXOflWo2M2MqyW4hCIFVVrmxnU2tseCOEy7Oacb+GXfv
 tHspDzXLIXvo3uNzXqFElQ/eJsq5ZOjoCGzedtsQT81YWgle2GINJSL6m+DPjCrl5kwwPv9+t
 z1O8y6ImzbIys6lrL8J8rlFkIFxSePxJEo9mHXciZzQxbdj4dy6LaSkYxyAa3MSSqu2ziKytu
 d56qRhcYdumdTlLW9JCKUGbf/mJir16HSmkmOzPPLZJg8YprbiZWy0OffE+1zF+3UOtLwT64/
 WWP4Z5Vdq5Bxa9bMgBqua/4CuggL//zQt9iKmOmUNaSWClCJdq7OqXp42ziVS8ByPx4IkD8Mx
 i/P3rtly6UluwTahHump2OwXxfXHtnCNjsnqOSF0PuSHHVAbTU9MLADsa6mWnxg3x9gRmzoKM
 DpGbg9nCegCsT5HsqLpXv3EybmdLsecm8WEYpzQPcNzGL6whVuUY6v4vGEjCjzantUqQu0lXA
 +wW8SNuCFrCzmIol7VxrsjygMFnmZPBerip0AoZsgAJGaE0piIVmU3PwQ==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Aug 2021 06:52:50 -0000

Hi,

Glenn Washburn wrote:
>  Despite having an alternative approach, do you have concerns or
> objections to my patch?

Not specifically. I initially only wanted to mention that there is
a xorriso alternative to setting LANG. Both ways have different
implications in detail. (LANG is global to the test code. The
xorriso charset commands would affect only the xorriso run.)

But my attempt to reproduce the problem failed and i do not yet know why
exactly your xorriso run had conversion problems although no explicit
character set conversion was demanded. So i hoped for an enlightening
error message.


> So unless I'm
> mistaken, you are confirming the issue this patch resolves.

It happens only if i tell xorriso explicitely that it shall convert to
UTF-8. In the next step it vanishes when i also tell xorriso to also
convert from UTF-8.

I will investigate further for the sake of a better xorriso.
If i find something of interest for GRUB then i will report.


Have a nice day :)

Thomas


