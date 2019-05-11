Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hPX8o-00079Q-5Q
	for mharc-grub-devel@gnu.org; Sat, 11 May 2019 14:54:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:44975)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andreas@rammhold.de>) id 1hPX8l-0006w4-A6
	for grub-devel@gnu.org; Sat, 11 May 2019 14:54:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <andreas@rammhold.de>) id 1hPWw2-0005Jh-Jj
	for grub-devel@gnu.org; Sat, 11 May 2019 14:41:27 -0400
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:44342)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <andreas@rammhold.de>) id 1hPWw2-0005I5-40
	for grub-devel@gnu.org; Sat, 11 May 2019 14:41:26 -0400
Received: by mail-wr1-x444.google.com with SMTP id c5so11023021wrs.11
	for <grub-devel@gnu.org>; Sat, 11 May 2019 11:41:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=rammhold-de.20150623.gappssmtp.com; s=20150623;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=/r+ijnqJSNWQAo7QvuAJAnl44uXCFPf1U8d9/0ipH5k=;
	b=q5nmzjeaCgfIU0aQizFNmkDCLe9UM8ynu041lwfvkLfOM0d89uObN6V4SLF3XlK6mB
	Iwi2I9SwqDTpgUEl/NOlB5n3P5lSvrYVILKZGpkiDsVle8euvOSMGNTZ2h6cuj7Jc3/Z
	Ga+gyDHFqT3sfrBq5kHRNbWzUfi/gp9UqBBGdgv7VtX7qgZhgmsQKZwjLV9OCjEmzpcz
	bFVGx/6IOPTf8Ig5lqTu7yArDX3xbUxm6Tw8S21lE9usnchrYVOaUI1zcRn4X7/hvSSW
	aZb73ZwzS8TSgpRbS3xZuumdfLdCy9m1lWohqr73tCrpB3Z2JBdrWbjZQXU/IAftLf7P
	ecLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=/r+ijnqJSNWQAo7QvuAJAnl44uXCFPf1U8d9/0ipH5k=;
	b=XQhrhBbsdpwpMhjLvjAHIn+VYcRoEiuHgruqN0kSmfrk8mH7h6vj0IDwt8RWR6XEwk
	xdwfQzFPFsRijq4IX4HJJsZgWt/RjF07o903CVqvQjpcgWlMKAQtDOfc9ClKRV/Gifq3
	QeONcYiUk6/Dl5pUvR4Sm++CGoWyRMzz0VrSBvrbOmQAyKDN7duOrlFZsYi91RZfEtlt
	tyjZ/SZ7h9N44Qb4+qZSlsrFDZNt3cABD7GO3C1VXeqMo8SDW1d4cZLzxZOrakEnjuLG
	aUUvwKfqw+XZjo7mrbkaLO9RnvZ41OXnWzVPHStyh2o1bcHyyhguEnfZVx16jihqhJ1U
	K3Qg==
X-Gm-Message-State: APjAAAX0llCGgBQPXqvD8zIS+ngSqDPtNLleGHd/Iv6ZVXtveUfCWTG8
	3qiC/MVJOLWpnGrpXNFHqELRzPzfgUw=
X-Google-Smtp-Source: APXvYqwNIYoDO7PfcKx5oqLMjExRZ53yVCFkY/EJIhkXVekCiFtXbLLCZdNtoBC77XJ5uJyh71AXAQ==
X-Received: by 2002:adf:e984:: with SMTP id h4mr12071666wrm.32.1557600083350; 
	Sat, 11 May 2019 11:41:23 -0700 (PDT)
Received: from ranzbook (p200300E53F31F70368FDFC4DABF01884.dip0.t-ipconnect.de.
	[2003:e5:3f31:f703:68fd:fc4d:abf0:1884])
	by smtp.gmail.com with ESMTPSA id x9sm5410197wmf.27.2019.05.11.11.41.21
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 11 May 2019 11:41:22 -0700 (PDT)
Date: Sat, 11 May 2019 20:41:20 +0200
From: andreas@rammhold.de
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH requesting feedback] resuce: allow disabling of the grub
	resuce shell
Message-ID: <20190511184120.6zeqbwxcpcwyowlf@ranzbook>
References: <20190501220656.19712-1-andreas@rammhold.de>
	<20190510113049.z2pweucsy4srolyi@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20190510113049.z2pweucsy4srolyi@tomti.i.net-space.pl>
User-Agent: NeoMutt/20180716
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::444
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
X-List-Received-Date: Sat, 11 May 2019 18:54:36 -0000

On 13:30 10.05.19, Daniel Kiper wrote:
> I am OK with the idea but the patch requires polishing and maybe splitting
> into two or more. And certainly it is not a release material.

Thanks for the feedback. Do you have some specific points that you would
like to see addressed? I certainly want the mentioned command line
switches to opt-in to the feature and write the documentation pieces.


Andi

