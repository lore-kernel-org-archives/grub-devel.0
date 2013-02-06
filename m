Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2v59-0005iD-Ih
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2013 21:49:55 -0500
Received: from eggs.gnu.org ([208.118.235.92]:40956)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1U2v57-0005hz-4h
	for grub-devel@gnu.org; Tue, 05 Feb 2013 21:49:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1U2v55-0004m0-RQ
	for grub-devel@gnu.org; Tue, 05 Feb 2013 21:49:53 -0500
Received: from mail-lb0-f181.google.com ([209.85.217.181]:47608)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1U2v55-0004lr-Kd
	for grub-devel@gnu.org; Tue, 05 Feb 2013 21:49:51 -0500
Received: by mail-lb0-f181.google.com with SMTP id gm6so789124lbb.26
	for <grub-devel@gnu.org>; Tue, 05 Feb 2013 18:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:in-reply-to
	:references:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=oFdl+O8TPjar+2+VfhB06EGzrl9tcaS+U/VWgm3qogE=;
	b=dqFfz+xSjqYQXPze0fn3SVwIfMhJBAJgl0SlvRuXXmFTimR9cZ3jzzNsP5UPo9jFGs
	URglfUBygFIB0rx8yQBqzhh0Q6lfdMTLTfxuZZ67hxp9lP9CPOu4395Tee2X6hdPD3u3
	S3/RnhgdCTiMFLgLWqoIfDvLzRRn1W7SJyVrzwoTEsaXE2RPKyyCpeMs9H9aPvtrFZrB
	8L7BVl2OLZxWsfAejNS6QPewlc4ZFYNRScnUp+Xq7xN+/tpcPsSqapmjyMpx4UJ8JTmt
	jp4NnAbb/XsTvhjgDzH85yFnXKd9F25OJutLEVkDia2t5hFMEFHue01Eq9OKod5W+uhv
	Kq6w==
X-Received: by 10.112.17.137 with SMTP id o9mr10952705lbd.15.1360118990361;
	Tue, 05 Feb 2013 18:49:50 -0800 (PST)
Received: from opensuse.site (ppp91-78-198-46.pppoe.mtu-net.ru. [91.78.198.46])
	by mx.google.com with ESMTPS id pk1sm11976194lab.0.2013.02.05.18.49.48
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Tue, 05 Feb 2013 18:49:49 -0800 (PST)
Date: Wed, 6 Feb 2013 06:49:46 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: fixed item-height, item-spacing, max-elements-shown etc
Message-ID: <20130206064946.4f4bc250@opensuse.site>
In-Reply-To: <1300573534.2534.1360095665212.JavaMail.root@collab.rosalab.ru>
References: <1300573534.2534.1360095665212.JavaMail.root@collab.rosalab.ru>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.10; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.181
Cc: vladimir.testov@rosalab.ru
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
X-List-Received-Date: Wed, 06 Feb 2013 02:49:54 -0000

В Tue, 5 Feb 2013 23:21:05 +0300 (MSK)
Vladimir Testov <vladimir.testov@rosalab.ru> пишет:

> Sorry, misprint. Should be "horizontal_pad" rather than "vertical_pad" in the patch included.
> 


Could you resend it without unrelated white space changes?

