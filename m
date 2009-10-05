Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MurjW-0000go-5x
	for mharc-grub-devel@gnu.org; Mon, 05 Oct 2009 13:52:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MurjU-0000gD-FJ
	for grub-devel@gnu.org; Mon, 05 Oct 2009 13:52:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MurjP-0000dH-DX
	for grub-devel@gnu.org; Mon, 05 Oct 2009 13:52:23 -0400
Received: from [199.232.76.173] (port=55410 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MurjO-0000dB-8L
	for grub-devel@gnu.org; Mon, 05 Oct 2009 13:52:18 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:41329)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MurjN-0004hy-Ap
	for grub-devel@gnu.org; Mon, 05 Oct 2009 13:52:17 -0400
Received: by fxm1 with SMTP id 1so2712187fxm.31
	for <grub-devel@gnu.org>; Mon, 05 Oct 2009 10:52:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=wfhlA952Oy94NK2DwE9XSeyha6Z6ddxlDtW4PyX+slo=;
	b=Z0q6qgkfqJvBTvpajLiEMmPIW/k5vua5rooQ5LPWhFEcqgJ5Artm2ckbaLot1rnTzK
	z+FqW6ykAjn/a9FLLyYZIdrlADaaVIEzivbPz4cdbgmF3LU2AcygdyuuPixoLfdenPO+
	6typKkL2g4q8ej9PPyShuzsvPf55KyX5BMLUs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=URynmrsNxFhGIbaAtCZNX8oS8Es5Pb72pCY0tFku5NWsP8OZYIHwvQw0qicpvOGlhR
	7twqAK/3FHR2EPoF07aw+tyHY5TRJoZ7xwgJBFinhePSHzFq3y8yHXtWl4Bio1MeQxYZ
	zinsHNt0uEQqmmU8GvlRNaAe872T+bvEPywxI=
MIME-Version: 1.0
Received: by 10.239.170.32 with SMTP id q32mr34908hbe.16.1254765135223; Mon, 
	05 Oct 2009 10:52:15 -0700 (PDT)
In-Reply-To: <ca0f59980910050335i1b74a8dcn551073708acb675d@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910040654j4beecb79hcaad85ef1f23df6b@mail.gmail.com>
	<2e59e6970910040906o4cd536bancb2655c7301d69ec@mail.gmail.com>
	<ca0f59980910040916x6b7dff4ewb0d7d46a0975a36a@mail.gmail.com>
	<ca0f59980910041305r5a5a7a37r34d67bdbcff3b1a@mail.gmail.com>
	<ca0f59980910041316j5fe482aej1e05ef1a154ee4f2@mail.gmail.com>
	<a5d587fb0910041520p5de4c426k7261e9b91066702d@mail.gmail.com>
	<ca0f59980910042145p4c491601v6dfc5d4ec182732c@mail.gmail.com>
	<a5d587fb0910050207k7a2b0529l7ca61b3923179c78@mail.gmail.com>
	<ca0f59980910050335i1b74a8dcn551073708acb675d@mail.gmail.com>
Date: Mon, 5 Oct 2009 12:52:15 -0500
Message-ID: <2e59e6970910051052le012f22i35fbe8b06c778a69@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 05 Oct 2009 17:52:24 -0000

> Perhaps the naming of margin_* property is a little misleading,
> perhaps I can rename them distance_* to remind it they're used as
> fixed distance to borders of parent.

That's undoubtedly the problem.

For example, Motif uses the term "attach" to achieve fixed distance
from the edge of the parent (or from a sibling component).

See e.g. http://www.cs.cf.ac.uk/Dave/X_lecture/node8.html


