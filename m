Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlDSg-0006r1-O5
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 02:53:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlDSY-0006qg-MW
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:53:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlDSP-00061R-Sx
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:53:26 -0500
Received: from mail-qa0-x232.google.com ([2607:f8b0:400d:c00::232]:37531)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlDSP-00061N-NM
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:53:17 -0500
Received: by mail-qa0-f50.google.com with SMTP id i13so7725464qae.2
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 23:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=6sEmYd0kp2VWcn6enrHdeuXNNNbRlns0EPyNEuGxs38=;
	b=i9j1y+6MdGRCNBhoA5T+GDGR1U5qbjy8vD73N7iLmaxnuOkV3w2r0F7st5BxzSZGh2
	ZShj8RAJ0SUIm5OTgWx4yWVMci7oOxLpg5nVNXWrV6OG0qad8/PRSyOmGSqOPOT8XpNK
	MBQSuTw5XQtks0SbSd4AqtVQDWC3K6vzFu7qU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=6sEmYd0kp2VWcn6enrHdeuXNNNbRlns0EPyNEuGxs38=;
	b=IvtCBgZRKv7J20RVN1VyqX7QIyZJzpaEngdPIgT/AaivQARXMn3P6iiiODFZBkhj2b
	+2/9VLeUx1q6eTM2TWnS2zPo89RKh9stCjls16P3aDHQNPM2wAWrL3x6UGUNU1lGGyd/
	bI01eyWMobNzlmTSBf7bBBSTTivOHFMniorlhzxGK1wLRhuw5+okk7XGwb5s+JbSF4+C
	ZjmRCo853Haj7wSqQJHL/1wkB0Cuq2XZ7iDCgXxm810V3WueRkVgPoOwYmttPPKOawoX
	1FWyEYhW7E0dyfFP9tBJxp41QNJZMrnVEcJLJptDaj80dJtQtocVh87uAKdi8KrKGUEa
	5eSg==
X-Gm-Message-State: ALoCoQnbw0cjMs+liaXHGhRA2ePFz0bWRGUmM5cxc3Ga8HLxnzIoGLstEgEtfmlkDHS04kXGS8Sw
MIME-Version: 1.0
X-Received: by 10.49.131.5 with SMTP id oi5mr12253395qeb.38.1385452397004;
	Mon, 25 Nov 2013 23:53:17 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Mon, 25 Nov 2013 23:53:16 -0800 (PST)
X-Originating-IP: [83.66.220.80]
Date: Tue, 26 Nov 2013 09:53:16 +0200
X-Google-Sender-Auth: JhthHV3UQXzkgy4iz_GVoUovYuQ
Message-ID: <CAPSTsktXYU+F-F-8LF8Pcu_QMWZ1aOrp=fBeeCVOkCcAhET4Ew@mail.gmail.com>
Subject: Re: [PATCH v2] Explicitly check for linking format to use for
	efiemu64 module
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::232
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
X-List-Received-Date: Tue, 26 Nov 2013 07:53:33 -0000

OK, I'll try it. But I need clarification:

* Should I copy the repo and do a git rollback on the copy?
* Easier to copy only grub/docs to another folder, but how do I start
the build then? The Makefile in grub/docs will fail just as when run
from top-level.

>> just copy grub.texi over
From my current repo, or an older ver?

