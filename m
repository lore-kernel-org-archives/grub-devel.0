Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dLrfE-0004fb-PJ
	for mharc-grub-devel@gnu.org; Fri, 16 Jun 2017 09:51:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1dLrf9-0004e3-Aa
	for grub-devel@gnu.org; Fri, 16 Jun 2017 09:51:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1dLrf5-0003Sq-D3
	for grub-devel@gnu.org; Fri, 16 Jun 2017 09:51:47 -0400
Received: from mx1.redhat.com ([209.132.183.28]:11702)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <javierm@redhat.com>) id 1dLrf5-0003Sf-3y
	for grub-devel@gnu.org; Fri, 16 Jun 2017 09:51:43 -0400
Received: from smtp.corp.redhat.com (int-mx02.intmail.prod.int.phx2.redhat.com
	[10.5.11.12])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id 0B485145FB7;
	Fri, 16 Jun 2017 13:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.3.2 mx1.redhat.com 0B485145FB7
Authentication-Results: ext-mx10.extmail.prod.ext.phx2.redhat.com;
	dmarc=none (p=none dis=none) header.from=redhat.com
Authentication-Results: ext-mx10.extmail.prod.ext.phx2.redhat.com;
	spf=pass smtp.mailfrom=javierm@redhat.com
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.redhat.com 0B485145FB7
Received: from [10.36.117.182] (ovpn-117-182.ams2.redhat.com [10.36.117.182])
	by smtp.corp.redhat.com (Postfix) with ESMTP id F3994902AB;
	Fri, 16 Jun 2017 13:51:39 +0000 (UTC)
Subject: Re: [PATCH 3/3] Core TPM support
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Matthew Garrett <mjg59@google.com>
References: <20170615002102.123757-1-mjg59@google.com>
	<20170615002102.123757-4-mjg59@google.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <88a4eb73-a76b-0afe-c3d6-8be2a2fa0e2c@redhat.com>
Date: Fri, 16 Jun 2017 15:51:38 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.1.0
MIME-Version: 1.0
In-Reply-To: <20170615002102.123757-4-mjg59@google.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.12
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.39]);
	Fri, 16 Jun 2017 13:51:41 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Fri, 16 Jun 2017 13:51:51 -0000

Hello Matthew,

I've tested your patches (plus the verify framework) today on a Lenovo
Thinkpad X1 Carbon with 2 different setups:

a) Infineon TPM1.2 chip

b) Intel PTT firmware-based TPM2.0

It works correctly in both cases, there are measurements made by grub2
on both PCR{8,9} as expected:

(a) $ grep PCR-0[8,9] /sys/devices/pnp0/00:08/pcrs

     PCR-08: 37 71 AD AB A9 10 83 D9 B2 63 B1 27 41 E6 33 F5 42 88 96 94 
     PCR-09: 18 46 A1 D9 31 D0 C4 66 FA 26 78 A2 B2 BA AF 80 E8 0E 8A 5D

(b) $ tpm2_listpcrs -L 0x4:8,9

    Bank/Algorithm: TPM_ALG_SHA1(0x0004)
    PCR_08: 37 71 ad ab a9 10 83 d9 b2 63 b1 27 41 e6 33 f5 42 88 96 94
    PCR_09: 18 46 a1 d9 31 d0 c4 66 fa 26 78 a2 b2 ba af 80 e8 0e 8a 5d

Before your patches, I only saw the measurement made by shim on PCR9:

(a) $ grep PCR-0[8,9] /sys/devices/pnp0/00:08/pcrs

    PCR-08: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 
    PCR-09: C9 EC 5F CF D2 1C 25 F0 EA 9D DF 51 FF 0C BE 20 3A 93 4E 2D

(b) $ tpm2_listpcrs -L 0x4:8,9

    Bank/Algorithm: TPM_ALG_SHA1(0x0004)
    PCR_08: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
    PCR_09: c9 ec 5f cf d2 1c 25 f0 ea 9d df 51 ff 0c be 20 3a 93 4e 2d

I've a couple of questions though, I'm new to TPM and trusted computing
in general so please forgive me if I say something wrong/silly :)

On 06/15/2017 02:21 AM, Matthew Garrett wrote:

> +
> +static grub_efi_boolean_t grub_tpm2_present(grub_efi_tpm2_protocol_t *tpm)
> +{
> +  grub_efi_status_t status;
> +  EFI_TCG2_BOOT_SERVICE_CAPABILITY caps;
> +
> +  caps.Size = (grub_uint8_t)sizeof(caps);
> +
> +  status = efi_call_2(tpm->get_capability, tpm, &caps);
> +
> +  if (status != GRUB_EFI_SUCCESS || !caps.TPMPresentFlag)
> +    return 0;
> +

The TCG EFI Protocol Specification (rev 00.13, March 2016) mentions that the
tdEFI_TCG2_BOOT_SERVICE_CAPABILITY StructureVersion Major and Minor should
be checked to determine the EFI_TCG2_BOOT_SERVICE_CAPABILITY struct version.

In fact, shim checks for this and instead use tdTREE_BOOT_SERVICE_CAPABILITY
if Major == 1 && Minor == 0. The EFI firmware on my Lenovo X1 Carbon reports
these values for the FW TPM2.0 so I first was expecting the code to fail. But
it works and I now see that the structures layout are equal so doesn't matter.

Do you think that we should be more strict on this? Or instead the shim code
could be simplified as you did here and avoid distinguish between the two?

> +
> +static grub_err_t
> +grub_tpm2_log_event(grub_efi_handle_t tpm_handle, unsigned char *buf,
> +		   grub_size_t size, grub_uint8_t pcr,
> +		   const char *description)
> +{
> +  EFI_TCG2_EVENT *event;
> +  grub_efi_status_t status;
> +  grub_efi_tpm2_protocol_t *tpm;
> +
> +  tpm = grub_efi_open_protocol (tpm_handle, &tpm2_guid,
> +				GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);
> +
> +  if (!grub_tpm2_present(tpm))
> +    return 0;
> +
> +  event = grub_zalloc(sizeof (EFI_TCG2_EVENT) + grub_strlen(description) + 1);
> +  if (!event)
> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> +		       N_("cannot allocate TPM event buffer"));
> +
> +  event->Header.HeaderSize = sizeof(EFI_TCG2_EVENT_HEADER);
> +  event->Header.HeaderVersion = 1;
> +  event->Header.PCRIndex = pcr;
> +  event->Header.EventType = EV_IPL;
> +  event->Size = sizeof(*event) - sizeof(event->Event) + grub_strlen(description) + 1;
> +  grub_memcpy(event->Event, description, grub_strlen(description) + 1);
> +
> +  status = efi_call_5 (tpm->hash_log_extend_event, tpm, 0, buf,
> +		       (grub_uint64_t) size, event);
> +

Have you looked at how to get the TPM2.0 event logs from Linux? The TCG EFI Protocol
Specification mentions that all events generated after a EFI_TCG2_GET_EVENT_LOG call
shall be stored in a EFI_CONFIGURATION_TABLE that could be retrieved by the OS before
a call to ExitBootServices().

I see that shim calls GetEventLogs() to trigger this switch and your patch doesn't.
But Linux still doesn't have support to lookup this table anyways, so I think it's OK.

It's also mentioned in the TCG ACPI (1.2 rev 8, February 2017) and TCG PC Client PFP
(rev 00.49, January 2017) specifications, that the TPM2 ACPI table has optional fields
for the Log Area Start Address (LASA) and Log Area Minimum Length (LAML). So that would
be similar to the TPM1.2 TCPA ACPI table. I guess Linux should need support for both?

Thanks a lot and best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

