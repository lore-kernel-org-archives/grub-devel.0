Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dYgBH-0006Ri-3G
	for mharc-grub-devel@gnu.org; Fri, 21 Jul 2017 18:13:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49470)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1dYgBE-0006Ra-Sz
	for grub-devel@gnu.org; Fri, 21 Jul 2017 18:13:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1dYgBD-0003cg-Ni
	for grub-devel@gnu.org; Fri, 21 Jul 2017 18:13:52 -0400
Received: from mail-it0-x231.google.com ([2607:f8b0:4001:c0b::231]:38157)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1dYgBD-0003c6-Gw
	for grub-devel@gnu.org; Fri, 21 Jul 2017 18:13:51 -0400
Received: by mail-it0-x231.google.com with SMTP id h199so13406153ith.1
	for <grub-devel@gnu.org>; Fri, 21 Jul 2017 15:13:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=zs6uuayqyQnHOpL8lfh6gLJIEOywdyRry/6MQ9v58oY=;
	b=ncPRwJjZ8fRzsHLono8DMgsDAUwsrr0YFkhBK47gS2s9TGSXCDvV1F46eF5YYq3cZ+
	hatiub/E9xy4JEL7GL+oJDfNHOjNdNrAsgwqwL/Dte1yxGKOhfPX/w60izcUttqDOh85
	A1FnyhgUfRj+nrREWGW40Gq/ExYOipvvml74usW20rZKaHeexOOgOSWb86FsKIxNy1mK
	1uYdVN6vNBBpMRMwuFdnOae3LGFi/QtW4/0D1f5/jWqztzALZMdNGUkFSaQKonieKVl8
	9IFutg2a+GsWLyYwpLTfmlYjTmhpzXrvVD1K2aSzt6Vjt8C86XmI1r4Pf4f6YTdl8Gmz
	KHyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=zs6uuayqyQnHOpL8lfh6gLJIEOywdyRry/6MQ9v58oY=;
	b=SuP2hv/qIXxzPSDU/5917WQqTP06H9skQapIeSzEICkifuDAmnJV6/y69cXQBNzINl
	4aAUn81yly8wXLaaTQfOdG5GHJiWErXjrTcly4Pd4LUErIUJPMRdwJ/elpZzUdfQyr7Y
	hgcf7Ce09zLz5zOB3RQf6io+BKGz8y1XnOLL0NTrmmtjwVWU9BwGNmavym2I5U0wCmKm
	jD/DdpkivjL/e6Fxb5+iDYBSiApZp/uNV+ytEJw9niqCtbAJ0rXTmnoK7FPT1pj1JCyy
	M3SORWkkbvSvUyg/HQWt8FPNforQ8ch7eIJdQH6LVAcuXopw7gUSqI33PJ3N0V3gg809
	uFyQ==
X-Gm-Message-State: AIVw1100nouYuJRe3JSA5/4O3cThGlNEe9mXAYR7RUzILI95PSeXEg6J
	b9xOU4FZUfouzJURkrnH78Z/L7JDc9sZ
X-Received: by 10.36.107.68 with SMTP id v65mr428916itc.129.1500675228942;
	Fri, 21 Jul 2017 15:13:48 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.162.148 with HTTP; Fri, 21 Jul 2017 15:13:48 -0700 (PDT)
In-Reply-To: <CAEaD8JN7B-1WJ-OUaWvVR5jJ0Ng-UxOdid1zt6hHj1y+ZyAf=w@mail.gmail.com>
References: <20170705211957.116885-1-mjg59@google.com>
	<20170705211957.116885-2-mjg59@google.com>
	<CAEaD8JN7B-1WJ-OUaWvVR5jJ0Ng-UxOdid1zt6hHj1y+ZyAf=w@mail.gmail.com>
From: Matthew Garrett <mjg59@google.com>
Date: Fri, 21 Jul 2017 15:13:48 -0700
Message-ID: <CACdnJuvC4HFvt2afj4rO_3xEOf1jvaY31Ryu3CRSQmvs+02h+w@mail.gmail.com>
Subject: Re: [PATCH 1/2] Verify commands executed by grub
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::231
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
X-List-Received-Date: Fri, 21 Jul 2017 22:13:53 -0000

On Fri, Jul 21, 2017 at 7:39 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> This omits all separators. So it considers e.g. ab and a b to be the same.
> Can we have a better array serialization? I.a. following 3 need to be
> distinguished:
> ab
> a b
> "a b"

It inserts a space after each argv, so I think ab and a b are already
distinguishable in the output? "a b" isn't, however, and that's
certainly a problem. I can see a few approaches to this:

1) Delimit with \0. That makes parsing the result more annoying, but
avoids any ambiguity.
2) Add quotes back in for any arguments that contain spaces
3) Do the verification before any parsing. Downside is that we don't
get any variable expansion, which doesn't really matter for the TPM
case but might not work for other use cases?

