Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP3yh-0003Sl-JI
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 07:46:16 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41406)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vincent.legoll@gmail.com>) id 1hP3yf-0003Sd-BE
	for grub-devel@gnu.org; Fri, 10 May 2019 07:46:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vincent.legoll@gmail.com>) id 1hP3ye-0002bz-CW
	for grub-devel@gnu.org; Fri, 10 May 2019 07:46:13 -0400
Received: from mail-it1-x136.google.com ([2607:f8b0:4864:20::136]:36664)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <vincent.legoll@gmail.com>)
	id 1hP3yd-0002b7-Rb
	for grub-devel@gnu.org; Fri, 10 May 2019 07:46:12 -0400
Received: by mail-it1-x136.google.com with SMTP id o190so8672790itc.1
	for <grub-devel@gnu.org>; Fri, 10 May 2019 04:46:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=CvO4p5N5Q6K20QijGRUDrrKzDCa3gsuK5VuM+KuDPlQ=;
	b=khLkTjvgbxOHHosK+FfaPQ7u34HAOiR2vx/HF1rl6+mkMwma3b6DpiLdxliMaJ1VQu
	icD0qH2+kVTzZWi1LqeM2eMfmrzXJ715XxmPMizGf1nN4xR6wO8xgPpbCB74+yRwRU8w
	SzKei+LtCQSq+/T9xFZ0hR0uqmqHn1IJPQaYjvuPUJRiNo1uM3fMNAbYzkz9ZgAfzgC1
	AJng/wzp+vlzStIlH0/gkD36e+V48IgJiY0+7RZq292blcttUmUBIqvRIGtPFveEaO5U
	wjnAXmjSQWcYhtjc0L2Us/Vb6sdI2UKtAwo/N/4ZZ3YQBn6mUTJhDd7qWgCVMLSgvnYC
	9JXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=CvO4p5N5Q6K20QijGRUDrrKzDCa3gsuK5VuM+KuDPlQ=;
	b=hevzeOrKi8IL4I+E0ytSqlLwq5JRvY2MeAQIfSlTuRm3kzkJqdTrUin9krV3u1IBbQ
	UTca0w+pY+qoWOKT3/I+BwWz4lBqXiLqVArZ9CXo81CowgBhbrDfSyVfmJz1oYvdFTbg
	1czQlASW+Y5/qs9dNe/CXpZNixC/FUW11/qnaoyr1Ubrhot70efkaOme2VqZDCSVfoYC
	M6INMFBzN48FZm1eDXaRWYxDEWE3DvhEF0sRkXxpTN9NKc73/BVijyRhSSfOcUnGX/0a
	OpduBE4+Jo1VRG5DncFaWKDp3IIEBIEhPjozpEw4jroLNj+uyPMitdV9HzBmgTe2J0FH
	iZmw==
X-Gm-Message-State: APjAAAXmZ2++EaUuk/cvzHNRKtHh2Hf9XAea107aNwosa1d9y1GdiHcq
	cwXKa2VLiM2FIbdAm26Uhq52CwgGu1RQzRi8nbAbX604
X-Google-Smtp-Source: APXvYqzJ2J1xxrqX0t3jPkkZzNf9yA7ioNB4GBytl1gLKOwvhpM0JIgVZ4XUFefGSlsFB5XT+TjZeyb1K5UcNuw59NQ=
X-Received: by 2002:a05:660c:78e:: with SMTP id
	h14mr7031866itk.49.1557488769738; 
	Fri, 10 May 2019 04:46:09 -0700 (PDT)
MIME-Version: 1.0
References: <20190427232149.29609-1-vincent.legoll@gmail.com>
	<20190510114039.bkw6dfbbooqr6rg7@tomti.i.net-space.pl>
In-Reply-To: <20190510114039.bkw6dfbbooqr6rg7@tomti.i.net-space.pl>
From: Vincent Legoll <vincent.legoll@gmail.com>
Date: Fri, 10 May 2019 13:45:58 +0200
Message-ID: <CAEwRq=qE7JLpMTo2cmwY3HtiKRMB1TwAz+gc4N=_uMywuptBFA@mail.gmail.com>
Subject: Re: [PATCH] Fix error message about the wrong command having failed:
	mformat instead of mcopy
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::136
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
X-List-Received-Date: Fri, 10 May 2019 11:46:14 -0000

Hello,

> May I add your SOB? If yes then Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Yes, and sorry to have forgotten to add it

-- 
Vincent Legoll

