Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lGGDh-00055I-7H
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2021 02:10:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33764)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1lGGDf-00053f-9w
 for grub-devel@gnu.org; Sun, 28 Feb 2021 02:10:23 -0500
Received: from bedivere.hansenpartnership.com ([2607:fcd0:100:8a00::2]:33440)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1lGGDb-0003bE-Mz
 for grub-devel@gnu.org; Sun, 28 Feb 2021 02:10:23 -0500
Received: from localhost (localhost [127.0.0.1])
 by bedivere.hansenpartnership.com (Postfix) with ESMTP id 04715128014A;
 Sat, 27 Feb 2021 23:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1614496215;
 bh=P+QJIHC6cm8NPJIAkz1mncK/UUiUSpxPf3bSxHVLnhk=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=YWohed/nIFX8bmcjdXP4vGcQOIn9mnw52zhyi1ZGiKUK6CJLh+WSqyBYncu0DxPit
 Y8lmUS9KyxjHI6h4nD6qS6a00kFNI2jRzSbJprIlyY94olfWBBEkmDKSGwBkdIdSAE
 vSX0kG72g1quzAKPtT5kl9Tq/qetkNFBQ0k2bM5M=
Received: from bedivere.hansenpartnership.com ([127.0.0.1])
 by localhost (bedivere.hansenpartnership.com [127.0.0.1]) (amavisd-new,
 port 10024)
 with ESMTP id M-u4n_uYCDfO; Sat, 27 Feb 2021 23:10:14 -0800 (PST)
Received: from jarvis.int.hansenpartnership.com (unknown
 [IPv6:2601:600:8280:66d1::527])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by bedivere.hansenpartnership.com (Postfix) with ESMTPSA id B15F012800FB;
 Sat, 27 Feb 2021 23:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1614496214;
 bh=P+QJIHC6cm8NPJIAkz1mncK/UUiUSpxPf3bSxHVLnhk=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=Io2r3SO1J0UdtniH7N+Xj2u2fj41LO5ZTO+RQxCV+VYp1mr9BrnN9JFQXqdIjG4z3
 4eje1KTx4HuYvQmGgEBtzenHXeawpicvt3o5OYkf05gyou7FawZSMqFE6t+VnV0LeS
 Swyjn4DzMBvaYxDuvroYBDIFZ5acF4kKOLNG9dvU=
Message-ID: <f4c04090e2a0c9623197f5b23ff03a6ad53a1c96.camel@HansenPartnership.com>
Subject: Re: [PATCH] tpm: Don't propagate measurement failures to the
 verifiers layer
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Javier Martinez Canillas <javierm@redhat.com>, Daniel Kiper
 <daniel.kiper@oracle.com>
Date: Sat, 27 Feb 2021 23:10:13 -0800
In-Reply-To: <20210227230505.2024714-1-javierm@redhat.com>
References: <20210227230505.2024714-1-javierm@redhat.com>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.34.4 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:fcd0:100:8a00::2;
 envelope-from=James.Bottomley@HansenPartnership.com;
 helo=bedivere.hansenpartnership.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 28 Feb 2021 07:10:23 -0000

On Sun, 2021-02-28 at 00:05 +0100, Javier Martinez Canillas wrote:
> Currently if an EFI firmware fails to do a TPM measurement for a
> file, the error will be propagated to the verifiers framework which
> will prevent it to be opened.
> 
> This mean that buggy firmwares will lead to the system not booting
> because files won't be allowed to be loaded. But a failure to do a
> TPM measurement isn't expected to be a fatal error that causes the
> system to be unbootable.
> 
> To avoid this, don't return errors from .write and .verify_string
> callbacks and just print a debug message in the case of a TPM
> measurement failure.

This does seem somewhat the wrong response.  For everyone who is doing
measured boot, this will cause a complete break of the verification
chain.   It looks like this is likely the fault of the bios vendor, so
why not push it back to source by failing the boot rather than
deferring the problem so it lands on the measured boot implementors.

This looks like a simple fault in the UEFI vendor (likely insufficient
log space), can't you simply force the motherboard OEM to issue a fix
rather than adding a work around to the open source project that first
detects it.

James



