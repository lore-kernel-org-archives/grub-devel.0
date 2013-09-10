Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VJWYV-0005uZ-IV
	for mharc-grub-devel@gnu.org; Tue, 10 Sep 2013 18:37:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50650)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJWYP-0005u2-5w
	for grub-devel@gnu.org; Tue, 10 Sep 2013 18:37:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJWYK-0000Um-PK
	for grub-devel@gnu.org; Tue, 10 Sep 2013 18:37:01 -0400
Received: from mail-ie0-f173.google.com ([209.85.223.173]:57069)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJWYK-0000Uc-KT
	for grub-devel@gnu.org; Tue, 10 Sep 2013 18:36:56 -0400
Received: by mail-ie0-f173.google.com with SMTP id m16so2032902ieq.32
	for <grub-devel@gnu.org>; Tue, 10 Sep 2013 15:36:56 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=nMbgMQUGUeHH5CKqhxIPxL0x6vCzvC95WENlPPOhbPg=;
	b=VjIFbQh2Po0kVOS8pxopcNqYnVPjWAu/Z/e/69wRoJWOgeJG89cfS44BQabvoApIHn
	fwsdoXJaZcRst2BY3MlhDKKg/0nt2MEKeRUsaIpu7+T0+xe54Ll7GjX2s+oRBB80ozZM
	+EIepPymvzeB0Hi0SQ1BQmOdXvyOkEFDG6PXXBmAbX13mCQdSkb8+69si2o8NKpxGZsx
	X74eOno/lPduZnYoAZV7dJVrFT4/8RgBoxLY8nmgYJ41QmkG8Xervy7wa3nvDVZAEnJM
	q+pfqe48x0AMoFtxvZ4HCQN/UdbQN66arsigEASYWFTmXsCK1F2/dHEp+BFeDP/c4yfx
	pbTQ==
X-Gm-Message-State: ALoCoQkCQPYEIQTouUp0Krt/7U5yEY0bU9ziVlXaxdYU4RPCvIa0t8LNMCqOP5AFUCuguFHya3zn
MIME-Version: 1.0
X-Received: by 10.42.51.6 with SMTP id c6mr583565icg.3.1378852616015; Tue, 10
	Sep 2013 15:36:56 -0700 (PDT)
Received: by 10.64.172.133 with HTTP; Tue, 10 Sep 2013 15:36:55 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1309101446090.2013@oretfbsg>
References: <20130829172603.GP18151@rocoto.smurfnet.nu>
	<20130910121333.GA2737@rocoto.smurfnet.nu>
	<alpine.GSO.2.00.1309101446090.2013@oretfbsg>
Date: Tue, 10 Sep 2013 23:36:55 +0100
Message-ID: <CAF7UmSzfqid8+WdVwNoYNX=xgph8=JSQ1VK+pGc91ykRCc=kaw@mail.gmail.com>
Subject: Re: calculation overflow in grub_mm_init_region (patch)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.173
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
X-List-Received-Date: Tue, 10 Sep 2013 22:37:05 -0000

On 10 September 2013 22:46, Seth Goldberg <seth.goldberg@oracle.com> wrote:
>   Why would region_end be zero?  That sounds like an invalid value.

Because when a heap region sits at the top of RAM, region base +
region size == 0.

/
    Leif

