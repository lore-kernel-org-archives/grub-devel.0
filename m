Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oAmSL-0004b3-NI
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2022 01:59:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49742)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oAmSJ-0004Zq-UL
 for grub-devel@gnu.org; Mon, 11 Jul 2022 01:59:39 -0400
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833]:34743)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oAmSI-0000kZ-1l
 for grub-devel@gnu.org; Mon, 11 Jul 2022 01:59:39 -0400
Received: by mail-qt1-x833.google.com with SMTP id g28so6191587qts.1
 for <grub-devel@gnu.org>; Sun, 10 Jul 2022 22:59:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=nMEVxjkkNF4TC7+j8wDq1/KuFzrfcplRZn7LdGbf0aY=;
 b=dqborqlLSOqjDbbJhQ3lLq3hO5S5JcXBWTrG9IneAwVNDPEJ0xu/SXsppTNjGUpIHA
 W8tCTOhv/fw/HTuYyZgDwWazxSd83UZ3JI7AiWDySQY0bJXgVFGMGm1ZoBe17cQmeh0k
 ISedQxFFXXP46wEjEkwFEnbzWMdkX/PaHPEnPd3wDAbCeiM4WWXs3a4xLe+5jN+TB8ki
 R0xFPhVspbwJZilW5MSHsYYRu8wy8X7R50yqx6Q9QhVvt56aRZJGBHazV8v270UL+DGA
 VKGROIZk6MQUUZpmiEvJxlGEoTKUQSD7umt41DDh4p53rqywyxQ7AJ4YhmQvKag5j86r
 yJdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=nMEVxjkkNF4TC7+j8wDq1/KuFzrfcplRZn7LdGbf0aY=;
 b=UHNRhPxuOAKlr/fj6o8N6q0Xxvaq45m3vKrMg5m+oUQhorgMjsR0sm/TdRtCFEqHE0
 EDJWb4UFdOWdO4+fU6DIabSCDyyhA4VM6uaqdVm0UM2TPhjWxtWnbOA/91AwBriqRNEI
 B8CaEhfjIBVJS3sri0C+c8l/B8f0u3v/m3AxIAEfp0oEBFUB+L9Bw8kzU2aZNQfRRVJk
 0ThAlG937HXRr0Dgt9jDCAvZO5IUzbPLtKaoUy6w9YJbEBguaan1afhRds7tUttE6tYa
 2iN2WP8BD8DEEpvu/okzkyVnZZS8Ho2+0FUjNlDfF/8AuJRnN6VKhxo5vKEbRcSf3OcJ
 4zTg==
X-Gm-Message-State: AJIora9CEtraRqmXWiLRJ1I4I85mBLmgTDWjB8lNoKnvrlcS+SU+UdwN
 w2ZqFtHKmVt2PPWiKvxeLNz/PBD1nuVkjA==
X-Google-Smtp-Source: AGRyM1uEjLpRKvr70oBgL/X9m3EaMl7MfM6Hm1qJo9F5vgzUI4+Gxs4/7eJUdE5V4Cjmzf/t6WK04A==
X-Received: by 2002:a05:622a:1d3:b0:31e:ab8e:ae0c with SMTP id
 t19-20020a05622a01d300b0031eab8eae0cmr7568777qtw.325.1657519176669; 
 Sun, 10 Jul 2022 22:59:36 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 t16-20020a05622a149000b00304e33f21f7sm4848496qtx.68.2022.07.10.22.59.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 10 Jul 2022 22:59:36 -0700 (PDT)
Date: Mon, 11 Jul 2022 00:59:33 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Chris Coulson
 <chris.coulson@canonical.com>
Subject: Re: [PATCH] kern/efi: Log a console error during a stack check failure
Message-ID: <20220711005933.57a2bf88@crass-HP-ZBook-15-G2>
In-Reply-To: <20220322170529.qdcty4f34ycusumc@tomti.i.net-space.pl>
References: <20220321151439.1879356-1-chris.coulson@canonical.com>
 <20220322170529.qdcty4f34ycusumc@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=development@efficientek.com; helo=mail-qt1-x833.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 Jul 2022 05:59:40 -0000

On Tue, 22 Mar 2022 18:05:29 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Mar 21, 2022 at 03:14:39PM +0000, Chris Coulson wrote:
> > The initial implementation of the stack protector just busy looped
> > in __stack_chk_fail in order to reduce the amount of code being
> > executed after the stack has been compromised because of a lack of
> > firmware memory protections. With future firmware implementations
> > incorporating memory protections such as W^X, call in to boot services
> > when an error occurs in order to log a message to the console before
> > automatically rebooting the machine.
> >
> > Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
>=20
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

I believe this is causing a build failure for arm64-efi with gcc 10.3.0, and
suspect this failure should occur on any gcc.

/builds/grub/grub-core/kern/efi/init.c:35:3: error: cannot initialize array=
 of =E2=80=98short unsigned int=E2=80=99 from a string literal with type ar=
ray of =E2=80=98unsigned int=E2=80=99
   35 |   L"* GRUB: STACK SMASHING DETECTED!!! *\r\n"
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:36566: kern/efi/kernel_exec-init.o] Error 1

Glenn


