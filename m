Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOtS3-00087j-Vf
	for mharc-grub-devel@gnu.org; Mon, 19 Nov 2018 18:59:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47222)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gOtS1-00087N-Du
	for grub-devel@gnu.org; Mon, 19 Nov 2018 18:59:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gOtS0-0006eh-Ah
	for grub-devel@gnu.org; Mon, 19 Nov 2018 18:59:33 -0500
Received: from mail-io1-xd41.google.com ([2607:f8b0:4864:20::d41]:44766)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1gOtS0-0006dG-4t
	for grub-devel@gnu.org; Mon, 19 Nov 2018 18:59:32 -0500
Received: by mail-io1-xd41.google.com with SMTP id r200so53502iod.11
	for <grub-devel@gnu.org>; Mon, 19 Nov 2018 15:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=vN73jdqJoS/jxjjiNO0AmqX4KQ6dgtJQ72ozraF/YVw=;
	b=qJDjoyYvg+E+jvEC6Ir+L3t/7ASDBICq8NMCvQhVPlt6t+7ZhuA+paaqUQfXeLtHZH
	muSLdqUiM/ZNeitZrRkjvbYfZY1eHUhNbst6eSnnwyCWJzQRnWGK9fF6iVwQqWZFdnQX
	LmaVxoeP2FczVbLIbah4fePuhvKu+wzF29VpJmkdRyozqHCccGG7Aiz9zHcZWhXgrMqJ
	rGNn9J3FZFPwJxmu0tv1FNBj1pAaylKxyjvJ/+lFq2/dViqqnKjoM5LOANyBMtOBkZA1
	TRf0MPoiPdkU/Z4++1tmA1FVpKQNsHY48QW6iIhg5C7etatHLb9mLZ9yWph6fYxWhcFl
	ZQKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=vN73jdqJoS/jxjjiNO0AmqX4KQ6dgtJQ72ozraF/YVw=;
	b=X+RiGrvBszwJhXIEtCb0x4vUf5VaiGbpTih7gZOnQEc1C62u4Aktm+Zz8sVUQC00xs
	uvNMnwbhrc3MMCsjw6laQwjD3A94hiUSQxuSxzpCQRcVVFEgMwGGMYVrGwnNiXI/2HNb
	gE9BQgD/UBLQInJzxh/qM2/r6948/IPLxJ5HQbCqfFHE27rVdTVUK9BlLcvvrY17ztA0
	fY8T3MQO3VP+8FSGtXIABTRjx9cA8qYmX8V5NPytCnCP5AZXZ8EfwCNtn5jGTD0AaJ/q
	6tUyjT9wGttGbslgOhW4CogXenau2Qjbo9hBFzY3ayFQmqCG3+9M0ht19Jrbg5xlvdZn
	135w==
X-Gm-Message-State: AA+aEWbX308lwTLoC9F9e4LflbI98W+A/hMoy6tg0X4Bd1Szey7wjdlv
	YsuUs+xQ5O2b2Lu/Kiw05Y3Flk8oAeRQhgl8Od9qHg==
X-Google-Smtp-Source: AFSGD/WGfjA3hVLbizDJXMe93CgzN6FxjClaov3N1/7JeUC8AaCqR+YEfX90VvDqjtxxLjsPTF4Yi5aQ3S4vVt0NKoU=
X-Received: by 2002:a6b:b217:: with SMTP id b23mr7922435iof.51.1542671969969; 
	Mon, 19 Nov 2018 15:59:29 -0800 (PST)
MIME-Version: 1.0
References: <20181114232454.45350-1-matthewgarrett@google.com>
	<20181114232454.45350-2-matthewgarrett@google.com>
	<eee82a8a-d680-477e-34ba-6c3b44fff6ff@gmail.com>
In-Reply-To: <eee82a8a-d680-477e-34ba-6c3b44fff6ff@gmail.com>
From: Matthew Garrett <mjg59@google.com>
Date: Tue, 20 Nov 2018 10:59:18 +1100
Message-ID: <CACdnJut=1Z=_qXWCLt4o9TDM+FM9VVK62Mi-D_33-HBbQXrH=w@mail.gmail.com>
Subject: Re: [PATCH V2 2/3] verifiers: Core TPM support
To: dpsmith.dev@gmail.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>, flihp@twobit.us,
	dpsmith@apertussolutions.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::d41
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
X-List-Received-Date: Mon, 19 Nov 2018 23:59:34 -0000

On Mon, Nov 19, 2018 at 1:13 AM Daniel P. Smith <dpsmith.dev@gmail.com> wrote:
>
> It would be great if the TPM commands that are using EFI protocol and
> exposed to TPM command module be name spaced under efi, e.g.
> grub_efi_tpm_log_event. As I lay in a TIS implementation, I can mimic a
> similar set of tis name spaced functions that can be #ifdef/#else (or
> any other mechanism GRUB maintainer's would prefer) switched between EFI
> and TIS.

I'm a little confused - if it's #ifdefed then surely there's no
namespace collision (because only one implementation can be built at
once)? If the goal is to allow one binary to support multiple
implementations then that's not impossible, but it's going to require
runtime registration of TPM callbacks rather than simply namespacing
stuff.

