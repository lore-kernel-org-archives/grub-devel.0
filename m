Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VJWaf-0006Fr-UH
	for mharc-grub-devel@gnu.org; Tue, 10 Sep 2013 18:39:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51338)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJWaa-0006Ej-W9
	for grub-devel@gnu.org; Tue, 10 Sep 2013 18:39:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJWaW-0001Kw-TD
	for grub-devel@gnu.org; Tue, 10 Sep 2013 18:39:16 -0400
Received: from mail-ie0-f172.google.com ([209.85.223.172]:34151)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJWaW-0001Ko-Oh
	for grub-devel@gnu.org; Tue, 10 Sep 2013 18:39:12 -0400
Received: by mail-ie0-f172.google.com with SMTP id c10so17752346ieb.17
	for <grub-devel@gnu.org>; Tue, 10 Sep 2013 15:39:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=8+F1dAdeRJYfsN3D8UPB1JtO7NEOBtF+fkLHnBhl1gc=;
	b=H0tshKt4FJ2EVFM2mGexRolR1QXONZhweZvYCUWZsxXLC0hi7XMvAcNCtk2WTF0KgX
	ATrLF9iRKL/wkmPU+SRKqmM/lTB/FxkWbHKTPaWwErRa7sA7u0hGx4TxEqawk/huu1FO
	LIdO+LJOfsYS1NPHNf0ZOXmJ9L00ZXqQz1Bx1q6K4zWE8cv/n3B6pmodrmntbxMyDxRl
	EvJwhqmVRixpwvP26suzOQVyxAaY/zIytT8EfFrAo+b5XIUrfmKN3pnA4GlmUJTt6NYv
	CLdQnI7ESNz2kUHdhWH4xhmyHQH7/eIyA69ouGWjwwExSHeS4QQLlVV+42S7+xVHWeeP
	BYWQ==
X-Gm-Message-State: ALoCoQnu+nT0n2HF4b7I9o3G++UsjJgD4bsQUE2FS7OBqAUoLNgb77vEwI0m/2PV7bu6eFGbJelb
MIME-Version: 1.0
X-Received: by 10.50.136.200 with SMTP id qc8mr11261366igb.52.1378852752285;
	Tue, 10 Sep 2013 15:39:12 -0700 (PDT)
Received: by 10.64.172.133 with HTTP; Tue, 10 Sep 2013 15:39:12 -0700 (PDT)
In-Reply-To: <CAF7UmSzfqid8+WdVwNoYNX=xgph8=JSQ1VK+pGc91ykRCc=kaw@mail.gmail.com>
References: <20130829172603.GP18151@rocoto.smurfnet.nu>
	<20130910121333.GA2737@rocoto.smurfnet.nu>
	<alpine.GSO.2.00.1309101446090.2013@oretfbsg>
	<CAF7UmSzfqid8+WdVwNoYNX=xgph8=JSQ1VK+pGc91ykRCc=kaw@mail.gmail.com>
Date: Tue, 10 Sep 2013 23:39:12 +0100
Message-ID: <CAF7UmSxgoaJ2VYsdHr7jpq5x2Gr-LVEpK23t-qe0RxMkcvxHbg@mail.gmail.com>
Subject: Re: calculation overflow in grub_mm_init_region (patch)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.172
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
X-List-Received-Date: Tue, 10 Sep 2013 22:39:21 -0000

On 10 September 2013 23:36, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> On 10 September 2013 22:46, Seth Goldberg <seth.goldberg@oracle.com> wrote:
>>   Why would region_end be zero?  That sounds like an invalid value.
>
> Because when a heap region sits at the top of RAM, region base +
> region size == 0.

(On that specific platform. In general, when it sits at the top of
addressable memory.)

/
    Leif

