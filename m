Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cUzfP-0005tK-Kg
	for mharc-grub-devel@gnu.org; Sat, 21 Jan 2017 12:41:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58546)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cUzfL-0005tC-2p
	for grub-devel@gnu.org; Sat, 21 Jan 2017 12:41:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cUzfH-0007Uc-3V
	for grub-devel@gnu.org; Sat, 21 Jan 2017 12:41:27 -0500
Received: from mail-lf0-x241.google.com ([2a00:1450:4010:c07::241]:34295)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cUzfG-0007Sh-Mg
	for grub-devel@gnu.org; Sat, 21 Jan 2017 12:41:23 -0500
Received: by mail-lf0-x241.google.com with SMTP id q89so10984078lfi.1
	for <grub-devel@gnu.org>; Sat, 21 Jan 2017 09:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=IQch3cesgU40/+H9eqbXBPKOtOmOuT/TQuH9/ghpn1U=;
	b=q8R11vmc6Yhc0QCdP35pfoTqVl4ctZAfypD+LcT9PKF3g0/GZwiJqdDggtHCDUp20s
	yLO0FWNGaNjb6aGreiFqcKQWVhq1iT02AOi2c/qIh5Fbfymafa1mptB0UisGMoofrlaX
	cIjGRHulipFiFakOyIuNnUdSDzB/qa6MZlTEpbh+pWctrcynqxDSfu3oDRvDy9p1eLWt
	usQlw8KIGE1rl6yP07YluMz0FGVXAUVCLlz3jmUb6UKv1EefosE66uvMrFfw1EEekzef
	ugybrbUJcXU3/jAyPUwxknB+IPVJrEcrD9VsKGB/bXgEgg+0+yUJeA4pTZ2sxNcFFg/n
	AN7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=IQch3cesgU40/+H9eqbXBPKOtOmOuT/TQuH9/ghpn1U=;
	b=LrKIEywszeL33KGwuhioA1zYkrj4o7Pq7xyDOpNlpzbMfD4TU3PlyZRDmf3rOr0WKH
	/Y9HXNW7y1skenKTuvQydJCRER6lCOAMs3XTP/WCDDfK/UkQ20K/CYD/unoliJgaTVQB
	KrijSapUiXuCtCnwsGX3VbleInXpCIyUpZXHTUZOFnfcygmrT3yad8WA2itJFVQaOThL
	PZLHQM1yFYI7ylW/COuzEP3oqNCHlpA6F04A35nXczu1Z+2c4YSB0X6xJnZJ0l7G8aTT
	TWPsXsqk3tPsEyDMYsf8/dmmpYvwqoct6l9FVIL1TT5mJCIcGB31UFZzkZ8KxkoZNI8B
	cAzg==
X-Gm-Message-State: AIkVDXKIZ9Ba3LZoD0BVSPoR9/EMLMbx2MExY3ZLOvlu527NyyKIN28ajlccbvUWFzNYwQ==
X-Received: by 10.25.141.147 with SMTP id p141mr6840939lfd.147.1485020479584; 
	Sat, 21 Jan 2017 09:41:19 -0800 (PST)
Received: from [192.168.1.3] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129]) by smtp.gmail.com with ESMTPSA id
	k127sm4640641lfg.10.2017.01.21.09.41.18
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 21 Jan 2017 09:41:19 -0800 (PST)
Subject: Re: [RFC 0/2] UEFI-based HTTP Boot
To: "Lin, Keng-Yu" <keng-yu.lin@hpe.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <1484874801-15420-1-git-send-email-ken.lin@hpe.com>
	<CAA91j0VtpjBk2GzXUR8U_k4sOYpfu2KuNp0gRqwhvApDZCX+RQ@mail.gmail.com>
	<TU4PR84MB02546227C003EEB4E1E79BE4AB700@TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM>
Cc: "Lin, Ken (HPS OE-Linux TDC)" <ken.lin@hpe.com>,
	"Chang, Clay (HPS OE-Linux TDC)" <clayc@hpe.com>,
	"Knippers, Linda" <linda.knippers@hpe.com>,
	"Ruan, Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <fa0247e3-e47c-7b18-8f46-35bceb11a77e@gmail.com>
Date: Sat, 21 Jan 2017 20:41:18 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <TU4PR84MB02546227C003EEB4E1E79BE4AB700@TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::241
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
X-List-Received-Date: Sat, 21 Jan 2017 17:41:30 -0000

21.01.2017 06:37, Lin, Keng-Yu пишет:
> 

> The main reason is HTTPS. We've been looking at it for a while.
Recently a few patches of HTTPS Boot were already merge in the EDK2 main
tree (before this, it was in the EDK2-staging tree).
> 
> Please see:
> https://github.com/tianocore/edk2/search?q=tls&type=Commits
> 
> For the software-based implementation, it will be a lot of works to
support this, e.g. interfaces to import or remove certificates, grub has

I do not see how your patch solves this either. UEFI provides no
guarantee that necessary certificates are available in non-volatile
store, so either your patch relies on some third-party software to do it
on every boot or on implementation specific behavior that stores
information permanently. Having hooks in grub to manage this information
would free it from these assumptions and then it does not matter whether
grub will manage it via EFI interface or using own internal implementation.

to depend on GnuTLS or OpenSSL libraries. This means that grub has to
release a new version once GnuTLS or OpenSSL bump their ABIs, etc.

GRUB already reuses libgcrypto. It may be possible to reuse gnutls in
the same way. Sure, it is a lot of work, but then this will also be
available on every platform.

> 
> The ideal picture from us is as below: * For the UEFI firmware v2.4
> and older: use the software-based HTTP
boot. The limitation is this does not include HTTPS.
> 
> * For the UEFI firmware v2.5 and newer: use the UEFI-based HTTP(S)
boot (this RFC patchset). Both HTTP and HTTPS are supported.

This hardly can be used in this form. First, grub is using SNP and
relies on being the only consumer of network device. We already had
quite serious problems when firmware raced with grub for card access.
Your patch spawns off additional protocol(s) that compete with grub.
This cannot work reliably unless we switch grub to MNP.

Second your patch completely bypasses grub event loop and busy waits for
transfer completion. It should hook into general grub net polling
framework.

> 
> I hope this help you and the other maintainers understand the
background of the HTTP(s) Boot patches from us.
> ________________________________________
> From: Andrei Borzenkov <arvidjaar@gmail.com>
> Sent: Friday, January 20, 2017 10:50:56 PM
> To: The development of GNU GRUB
> Cc: Lin, Ken (HPS OE-Linux TDC); Chang, Clay (HPS OE-Linux TDC); Lin, Keng-Yu; Knippers, Linda; Ruan, Michael (HPS OE-Linux/VMware TDC)
> Subject: Re: [RFC 0/2] UEFI-based HTTP Boot
> 
> On Fri, Jan 20, 2017 at 4:13 AM, Ken Lin <ken.lin@hpe.com> wrote:
>> This RFC patchset is stacked on the previous HTTP boot patchset:
>> https://lists.gnu.org/archive/html/grub-devel/2016-12/msg00088.html
>> It re-uses some code from it, e.g. the DCHPACK
>> with vendor_class_identifier=HTTPClient.
>>
>> Instead of implementing HTTP and HTTPS boot totally from software,
>> UEFI firmware already defines APIs for HTTP(s).
>> Please check UEFI spec. 2.5 and plus for the detail:
>>
>> 28.6 EFI HTTP Protocols
>>
> 
> Without reviewing patches themselves - we usually prefer to rely on
> firmware as little as possible. We already have HTTP support, so what
> is missing in grub that requires what amounts to full
> re-implementation? Cannot we rather fix our HTTP support instead? This
> will automatically benefit all supported platforms, of which EFI is
> just one.
> 
>> Then why two implementations? For older UEFI firmwares (UEFI 2.4 and older),
>> the HTTP(s) APIs are not available. In the case,
>> Grub can fall back to the software-based implementation.
>> In the first patch of this patchset, grub-core/net/drivers/efi/efihttp.c:76 to 81
>> is the code to query if the HTTP Protocol is supported by the UEFI firmware.
>>
>> This patchset was tested on QEMU+OVMF and it works flawlessly.
>>
>> The main goals of this RFC is to ask for opinions and suggestion to make
>> the first patch modularized as much as possible.
>> In the second patch, there is some codes related TCP re-transmission
>> that need to pass by for the HTTP Boot to work.
>>
>> More details are described in the logs of each patch.
>>
>>
>> Ken Lin (2):
>>   net: add efihttp to do HTTP(S) Boot by UEFI HTTP Protocol
>>   net: workaround to bypass corruption of the efihttp function pointer
>>
>>  grub-core/Makefile.core.def         |   1 +
>>  grub-core/net/bootp.c               |   6 +
>>  grub-core/net/drivers/efi/efihttp.c | 386 ++++++++++++++++++++++++++++++++++++
>>  grub-core/net/drivers/efi/efinet.c  |   1 +
>>  grub-core/net/net.c                 |  39 +++-
>>  include/grub/efi/api.h              |  17 ++
>>  include/grub/efi/http.h             | 221 +++++++++++++++++++++
>>  include/grub/err.h                  |   3 +-
>>  include/grub/net.h                  |   1 +
>>  9 files changed, 672 insertions(+), 3 deletions(-)
>>  create mode 100755 grub-core/net/drivers/efi/efihttp.c
>>  create mode 100755 include/grub/efi/http.h
>>
>> --
>> 2.7.4
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel


