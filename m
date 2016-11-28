Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBQDT-00074G-MY
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2016 12:59:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55683)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBQDR-00073E-Ot
	for grub-devel@gnu.org; Mon, 28 Nov 2016 12:59:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBQDO-0001q3-Od
	for grub-devel@gnu.org; Mon, 28 Nov 2016 12:59:45 -0500
Received: from mail-lf0-x244.google.com ([2a00:1450:4010:c07::244]:34563)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cBQDO-0001ou-BC
	for grub-devel@gnu.org; Mon, 28 Nov 2016 12:59:42 -0500
Received: by mail-lf0-x244.google.com with SMTP id o141so10297340lff.1
	for <grub-devel@gnu.org>; Mon, 28 Nov 2016 09:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=ZEpwsMbGDEBgvPnf7eYoEPH5hOikGvcsULAqrGe3Kkg=;
	b=MJHSKV8iW5CwxeETJQe8GcLyUvUOL6fnaroiwYUfmEz6uL2HQklU23eUSGs4jLkFjy
	7S3Ou/2dippA7KB4Qo0hEEWEwnIeqe2c5nBjJd8FSidiy6QMRClsNvzUiz40XSgZusNk
	dSenoDey1dfWoNXzYjUd/NXCAPbjVfCi1zNf57ZgPcnIdrRrMrcYBGWlJa7ln/gFScSp
	cF7ZU9krkQW5tA16upyIJrLfK5xu6MuPV2+lULHiCuWIqD07iYyhxNOXpwFk5oQG5zcO
	FxLHh1nCHI4NqCvSFGGCfuPrCEilE2ztCk1lXamRskqwQ+/eZenHsysM4Jbr0jheoxZl
	lKjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=ZEpwsMbGDEBgvPnf7eYoEPH5hOikGvcsULAqrGe3Kkg=;
	b=iL9H66XT/Ga+Wvhy2YTLIPRVgAQPevhWu4utew85PhZ5Z4AYVXfY3GSARlA+Cdh0Es
	zmZssW0dRi0QptyK0V3EJ64Esr4cdXbzkPvg+lOF1cNDS6qCBdkdWcU7OrPTeA22PbDE
	rEypSdSBz71XQGO313ge+m6XXe7vgIlKQWrOV8DwhYStQX9cbLnew10Aqx4NQbCNONC2
	zOiwgqnYavHFGF0WmGu9Sl8ucdTtjsZCAdCst30mEIXVYupWJpDNx8hUXw/vDKPCMKcF
	i97WvYi0Bqw3RTORPTsGNL15UN2hIGTST1YsCNNni1Z9BlWAleRdNmcSgKQMzx0jocSF
	ajLA==
X-Gm-Message-State: AKaTC02o9SWQ/R37Y9XiFIAI78C01hasjA2Xx4PhXnPOoYRDr3ZIxwUVpaQa62bFhFMpiw==
X-Received: by 10.25.170.198 with SMTP id t189mr7021015lfe.129.1480355979341; 
	Mon, 28 Nov 2016 09:59:39 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110]) by smtp.gmail.com with ESMTPSA id
	u74sm13109551lfi.9.2016.11.28.09.59.38
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 28 Nov 2016 09:59:38 -0800 (PST)
Subject: Re: [MULTIBOOT2 DOC PATCH v2 06/11] multiboot2: Add description of
	EFI image handle tags
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
	xen-devel@lists.xenproject.org
References: <1480020010-18421-1-git-send-email-daniel.kiper@oracle.com>
	<1480020010-18421-7-git-send-email-daniel.kiper@oracle.com>
Cc: andrew.cooper3@citrix.com, eric.snowberg@oracle.com, jgross@suse.com,
	konrad.wilk@oracle.com, phcoder@gmail.com, seth.goldberg@oracle.com
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <cf26b4bb-8f36-a1bb-4845-135bb06b0454@gmail.com>
Date: Mon, 28 Nov 2016 20:59:38 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <1480020010-18421-7-git-send-email-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=windows-1251
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::244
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
X-List-Received-Date: Mon, 28 Nov 2016 17:59:46 -0000

24.11.2016 23:40, Daniel Kiper пишет:
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  doc/multiboot.texi |   28 ++++++++++++++++++++++++++++
>  doc/multiboot2.h   |   16 ++++++++++++++++
>  2 files changed, 44 insertions(+)
> 
> diff --git a/doc/multiboot.texi b/doc/multiboot.texi
> index cc1edab..dca3e62 100644
> --- a/doc/multiboot.texi
> +++ b/doc/multiboot.texi
> @@ -1288,6 +1288,34 @@ u32     | size = 8          |
>  
>  This tag indicates ExitBootServices wasn't called
>  
> +@subsection EFI 32-bit image handle pointer
> +@example
> +@group
> +        +-------------------+
> +u32     | type = 19         |
> +u32     | size = 12         |
> +u32     | pointer           |

Why it is not u_phys or u_virt as appropriate?

> +        +-------------------+
> +@end group
> +@end example
> +
> +This tag contains pointer to EFI i386 image handle.
> +Usually it is boot loader image handle.
> +
> +@subsection EFI 64-bit image handle pointer
> +@example
> +@group
> +        +-------------------+
> +u32     | type = 20         |
> +u32     | size = 16         |
> +u64     | pointer           |

Same. Again, why there are two tags in the first place? It sounds like
perfect fit for "data of the same size as target architecture
[virtual|physical] address size".



