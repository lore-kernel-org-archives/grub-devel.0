Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mi4ac-00029U-Mz
	for mharc-grub-devel@gnu.org; Mon, 31 Aug 2009 06:58:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mi4ab-00029N-JQ
	for grub-devel@gnu.org; Mon, 31 Aug 2009 06:58:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mi4aZ-000293-7l
	for grub-devel@gnu.org; Mon, 31 Aug 2009 06:58:20 -0400
Received: from [199.232.76.173] (port=45982 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mi4aZ-00028y-2x
	for grub-devel@gnu.org; Mon, 31 Aug 2009 06:58:19 -0400
Received: from mx20.gnu.org ([199.232.41.8]:12922)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <hramrach@gmail.com>) id 1Mi4aY-0000vx-HO
	for grub-devel@gnu.org; Mon, 31 Aug 2009 06:58:18 -0400
Received: from fg-out-1718.google.com ([72.14.220.159])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mi4aU-0000A3-8Y
	for grub-devel@gnu.org; Mon, 31 Aug 2009 06:58:14 -0400
Received: by fg-out-1718.google.com with SMTP id 22so406337fge.12
	for <grub-devel@gnu.org>; Mon, 31 Aug 2009 03:58:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=GIk2udkq1TNt5l1aUbRXMkHC5zAuCQtPP/T0jABGegU=;
	b=ijQUndfM2/kU6MmoEfTmy38Pww2Y5PWxPOSnFHgnY9CJTHXwSiiOItPjc8AE4xWIQU
	003IVyY9pIcQII95xSar+VlI412rRfyne0KqKJ/bRZRQ5canlkYCwTZGq3E8dgMex+gV
	LH7SRgdx1b7oRKG1Q1OWdTeo0Nl24YCwBObA4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=XMvWq55QUd2zqwFZ8/podsVAAh5XOvo+ZL5RZaPMP891p/enWZC3yYOvyNEOx6yOzr
	om6Vf50bj2SxV4txD4i987/SqPkRzWN+t0ECErgJ0GBusDJz2ZKB65AIXeibU8uRKKmf
	GPZ6c3Odrccsd6Gyf0xLiYV724ur/qgX/CaGQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.184.35 with SMTP id h35mr986399fgf.18.1251716292580; Mon, 
	31 Aug 2009 03:58:12 -0700 (PDT)
In-Reply-To: <d7ead6de0908301437s45e0e42dk7ba45f80ae7c9666@mail.gmail.com>
References: <d7ead6de0908301437s45e0e42dk7ba45f80ae7c9666@mail.gmail.com>
Date: Mon, 31 Aug 2009 12:58:12 +0200
X-Google-Sender-Auth: e318bcf2e617c225
Message-ID: <a5d587fb0908310358j6b50bee8r24f89251ebfb9655@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] SDL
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
X-List-Received-Date: Mon, 31 Aug 2009 10:58:21 -0000

2009/8/30 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> Rediffed SDL patch. On top of my videomask, autogfx and doublebuf
> patches. HTH for debugging before making release
>

Does SDL support rotation/mirroring of the graphical output? It would
be nice if we could test that in SDL as well.

Thanks

Michal


