Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZmASJ-0002Wf-Hp
	for mharc-grub-devel@gnu.org; Tue, 13 Oct 2015 21:02:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35236)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yhlu.kernel@gmail.com>) id 1ZmARD-0001es-6H
	for grub-devel@gnu.org; Tue, 13 Oct 2015 21:01:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yhlu.kernel@gmail.com>) id 1ZmARB-0006FE-TU
	for grub-devel@gnu.org; Tue, 13 Oct 2015 21:01:03 -0400
Received: from mail-vk0-x22d.google.com ([2607:f8b0:400c:c05::22d]:34056)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yhlu.kernel@gmail.com>) id 1ZmARB-0006F4-OK
	for grub-devel@gnu.org; Tue, 13 Oct 2015 21:01:01 -0400
Received: by vkat63 with SMTP id t63so21260434vka.1
	for <grub-devel@gnu.org>; Tue, 13 Oct 2015 18:01:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:cc:content-type;
	bh=EVz5QnekE+S9yAbVrO5juTLK0J7taqtjeFu1/flnL3Y=;
	b=i5zxql4IBGtbjUEJQRye0y9SI8HkSoXUfe3YTZVzRVpkOZIc0COd3pSQ6Z38XxyGLY
	wR3QkjlLtyRRuPy40azBiwIUZDKSvTxXt0xd71WfysT8gIVMWkiUCZ9A5oNEXhkq7v8o
	r9jpxu3vw7Gu1RStv+zALGVs6Q4aRTFtc4TqSaybyw9uD8gblSfa1pP2oLt/1Sd8D38U
	iIH3froqrlieXOzLIjMlRevHMLxejoz1/tHfUNkzuHPCoVwm2zt8bRi+K+PgZZBiGuMc
	e1/Zpr9Z+q3U8Cri1dAaNcBFXYXvRCSjLrZLgKGi9Ap8mkHoCFQT8uPLhNXZZJQno2CV
	J5uA==
MIME-Version: 1.0
X-Received: by 10.31.54.134 with SMTP id d128mr229228vka.154.1444784460705;
	Tue, 13 Oct 2015 18:01:00 -0700 (PDT)
Sender: yhlu.kernel@gmail.com
Received: by 10.103.45.72 with HTTP; Tue, 13 Oct 2015 18:01:00 -0700 (PDT)
In-Reply-To: <20151013221106.GA6558@router-fw-old.local.net-space.pl>
References: <20151001.182655.371384337.d.hatayama@jp.fujitsu.com>
	<560D1E07.3090902@redhat.com> <560D7328.5050009@gmail.com>
	<20151013221106.GA6558@router-fw-old.local.net-space.pl>
Date: Tue, 13 Oct 2015 18:01:00 -0700
X-Google-Sender-Auth: CbcsuLeU8w4vSQrjs6ylOFn7syA
Message-ID: <CAE9FiQU_MkrGDS32P08ja4Txw-rQ0QxhL0a=yVM3HqAuOeunNw@mail.gmail.com>
Subject: Re: [grub PATCH] efinet: disable MNP background polling
From: Yinghai Lu <yinghai@kernel.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::22d
Cc: arvidjaar@gmail.com, edk2-devel-01 <edk2-devel@ml01.01.org>,
	HATAYAMA Daisuke <d.hatayama@jp.fujitsu.com>, glin@suse.com,
	seth.goldberg@oracle.com, Mark Salter <msalter@redhat.com>,
	Laszlo Ersek <lersek@redhat.com>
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
X-List-Received-Date: Wed, 14 Oct 2015 01:01:04 -0000

On Tue, Oct 13, 2015 at 3:11 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Thu, Oct 01, 2015 at 08:53:44PM +0300, Andrei Borzenkov wrote:
>> Hatayama-san, would you consider implementing MNP-based driver for GRUB?
>> Having at least proof of concept available for testing would be good.
>
> Are we sure that we want to migrate to MNP? As I saw others (e.g. PXELINUX,
> iPXE) use SNP and it work for them.
>
> If yes then I can post my unfinished rebase work for Solaris GRUB2 MNP patches.
> I did that for our internal needs, however, I did not finish it because usptream
> GRUB2 solved our problems. Well, patches are very raw, based on very old GRUB2
> (Apr 2012) and do not build. However, maybe they could be a good starting point
> for further work.

I ported that on top of grub2 upstream this January. It is based on
upstream of 2015-01-28.
so need to revert 4fe8e6d f348aee c52ae40 49426e9 cf2b4a3 from current upstream.

We (x86 system group) have used it internally for a while. It solved
all the uefi pxe booting
problems that we met with grub2, like 1g intel supper slow, or 10g
intel does not even start.

Thanks

Yinghai

