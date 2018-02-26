Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eqIdI-0001JA-D0
	for mharc-grub-devel@gnu.org; Mon, 26 Feb 2018 08:15:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59717)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1eqIdH-0001Iy-1T
	for grub-devel@gnu.org; Mon, 26 Feb 2018 08:15:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1eqIdG-0006iJ-3P
	for grub-devel@gnu.org; Mon, 26 Feb 2018 08:15:55 -0500
Received: from mail-wr0-x22a.google.com ([2a00:1450:400c:c0c::22a]:44791)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1eqIdF-0006hf-Qu
	for grub-devel@gnu.org; Mon, 26 Feb 2018 08:15:54 -0500
Received: by mail-wr0-x22a.google.com with SMTP id v65so21132290wrc.11
	for <grub-devel@gnu.org>; Mon, 26 Feb 2018 05:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=k3X7hhlDENkKIbh2s7D38W1aaT/CD2S5w6lm1y9Fht4=;
	b=f9WWDYnAA1/Lnr0OgzWDJBiksGbaquz/lbAiZcsV7MyjWmskmGF0rysLcgPNoLGah8
	cS6vh8GddzV1fnZ+Q9bUCpynVvPJ5iuO1DoxNlHArQSZOEsZkOp3BuaG6UNTQFqmLvHF
	mymXrIjIY1JQkta98zO8Y3SQ0+CInhS3wvkwA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=k3X7hhlDENkKIbh2s7D38W1aaT/CD2S5w6lm1y9Fht4=;
	b=Id9crnrzuKkGLLAzaQe4lA6DTeUEhr8SkUqhX2WQppU+Q4B6ciR0s2DGKEJGBWN9ft
	a6Wyz8cVxjhA6ShbwW6P2zyr/Da4JpPiLSJyA1kvunnITnDQNEZ4CSTcqxWoNmhKw3Zg
	YnTwN98NhFoBbD32k/38I7ZtPgbJE4cJjBpuuB82yV6ka2Q2Cq08oSRi0V9mwy3Vt1ya
	xQFETfXlItLWok9xXKfZDHC58WTn4ZMqOfGFfpaxt/K0LoEf+o0jtXvb7p1UW+BAcx85
	HRRkHFwlSe7zZZEze7uffQOY22yPnNaJUXLnwT/ESj5o8lytxHDoyA0NkEK8HYTsEBW+
	EGOA==
X-Gm-Message-State: APf1xPAafYzEioQ1DgOHO+esXJnj+lp0TL3ShXJeyj6oKwR4mdPvxQ6Q
	rONDs0vF/3+vDoCAg8tLCXD1OA==
X-Google-Smtp-Source: AG47ELv+RTTwqtVCIkX3npOtQC8ITwmQe8XEwtbvv0EgJ6QH0mbcA7bZTonI3GR1xciUSwEoFSASeA==
X-Received: by 10.223.144.35 with SMTP id h32mr1456927wrh.2.1519650952417;
	Mon, 26 Feb 2018 05:15:52 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	g96sm8723699wrd.73.2018.02.26.05.15.50
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 26 Feb 2018 05:15:51 -0800 (PST)
Date: Mon, 26 Feb 2018 13:15:49 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 00/10] various cleanup
Message-ID: <20180226131548.4fvpyjrpgwogo7da@bivouac.eciton.net>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180215103418.GR19041@olila.local.net-space.pl>
	<20180223221108.GI20614@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180223221108.GI20614@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22a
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
X-List-Received-Date: Mon, 26 Feb 2018 13:15:56 -0000

On Fri, Feb 23, 2018 at 11:11:08PM +0100, Daniel Kiper wrote:
> > > 9-10/10 Switches to use the arm/arm64 kernel header structs in the
> > >         "file" command".
> >
> > I am OK, excluding patch 9, with this patch series. If there are no
> > objections I will apply patches 1-8 and 10 next week.
> 
> Due to conflicts in patch 10 I have just applied patches 1-8.
> Please repost patches 9 and 10.

I could re-post them, but they would look identical.
I'm a bit confused as to what the conflict is, since I can rebase the
two commits onto current master without issues, and cherry-pick them
cleanly.

Could you try cherry-picking them from
https://git.linaro.org/people/leif.lindholm/grub.git/log/?h=linux-cleanup
?

If you still have issues, can you show me the conflict?

Best Regards,

Leif

