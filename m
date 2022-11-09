Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osj96-0003of-C1
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 06:21:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quic_llindhol@quicinc.com>)
 id 1osj92-0003oM-TV
 for grub-devel@gnu.org; Wed, 09 Nov 2022 06:21:25 -0500
Received: from alexa-out-sd-01.qualcomm.com ([199.106.114.38])
 by eggs.gnu.org with esmtps (TLS1.2:RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <quic_llindhol@quicinc.com>)
 id 1osj8s-0003vG-0v
 for grub-devel@gnu.org; Wed, 09 Nov 2022 06:21:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=quicinc.com; i=@quicinc.com; q=dns/txt; s=qcdkim;
 t=1667992874; x=1699528874;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=ShLElFaFIYK4n7iGWpY8xZ1MwxJ2d7OY9pI0LKkXRrs=;
 b=q/tu6C5YHhh/SPpIaVAxKNfyNDcNKu1Q8Pe5e/apGro6D1aeqxXFxBuO
 9Csnd/IGfMJjHU9r5VXq/RMKPP+wBIYUL7KYUj0WNB6UBG+fSmjlcj/VC
 tuh89OzjwCeXEtas2oq9cyDhM9s6XRBNOd70zB/vMNEHjAt1kLUJbqmWW 8=;
Received: from unknown (HELO ironmsg-SD-alpha.qualcomm.com) ([10.53.140.30])
 by alexa-out-sd-01.qualcomm.com with ESMTP; 09 Nov 2022 03:21:10 -0800
X-QCInternal: smtphost
Received: from nasanex01c.na.qualcomm.com ([10.45.79.139])
 by ironmsg-SD-alpha.qualcomm.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Nov 2022 03:21:10 -0800
Received: from qc-i7.hemma.eciton.net (10.80.80.8) by
 nasanex01c.na.qualcomm.com (10.45.79.139) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.986.29; Wed, 9 Nov 2022 03:21:08 -0800
Date: Wed, 9 Nov 2022 11:21:05 +0000
From: Leif Lindholm <quic_llindhol@quicinc.com>
To: Ard Biesheuvel <ardb@kernel.org>
CC: Daniel Kiper <dkiper@net-space.pl>, Atish Patra <atishp@rivosinc.com>,
 <grub-devel@gnu.org>, Heinrich Schuchardt
 <heinrich.schuchardt@canonical.com>, Fu Wei <tekkamanninja@gmail.com>, Nikita
 Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>, Julian
 Andres Klode <julian.klode@canonical.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
Message-ID: <Y2uNIYMmMNbJr1Qo@qc-i7.hemma.eciton.net>
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
X-Originating-IP: [10.80.80.8]
X-ClientProxiedBy: nasanex01a.na.qualcomm.com (10.52.223.231) To
 nasanex01c.na.qualcomm.com (10.45.79.139)
Received-SPF: pass client-ip=199.106.114.38;
 envelope-from=quic_llindhol@quicinc.com; helo=alexa-out-sd-01.qualcomm.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 09 Nov 2022 11:21:25 -0000

On Tue, Nov 08, 2022 at 17:36:51 +0100, Ard Biesheuvel wrote:
> > I can agree that hdr_offset makes more sense but
> > Documentation/riscv/boot-image-header.rst names this member as res3.
> > So, I would rename hdr_offset to res3 too. Or fix
> > Documentation/riscv/boot-image-header.rst in the kernel. Or, least
> > preferred, explain in the commit message why you do not rename this
> > member and add to the comment that this member is named res3 in the
> > documentation.
> 
> Can we get rid of these header definitions entirely?
> 
> The only GRUB code that seems to care about the fields that are not
> defined in the PE/COFF spec is grub_cmd_file(), which currently parses
> the magic field, but given that we only support EFI boot anyway, that
> code should just parse the PE machine type instead.

Right, so your patch from August dropped that check in the loader
itself. I missed that one.

The drawback to that is that not all EFI executables are destined for
the Linux loader. So while trying to boot them using the linux loader
is definitely user error, that change removed a potentially useful
user-visible error message.

/
    Leif

