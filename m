Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SN4dF-0006oZ-Rn
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 11:59:53 -0400
Received: from eggs.gnu.org ([208.118.235.92]:49631)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SN4dC-0006iA-Qy
	for grub-devel@gnu.org; Wed, 25 Apr 2012 11:59:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SN4d3-0006OP-J4
	for grub-devel@gnu.org; Wed, 25 Apr 2012 11:59:50 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:58494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SN4d3-0006My-CW
	for grub-devel@gnu.org; Wed, 25 Apr 2012 11:59:41 -0400
Received: by qcsd16 with SMTP id d16so190534qcs.0
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 08:59:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=lHWQAST2Mx/+CtHRaVBMTDXEe/AORWa0QqOyDDy+WsM=;
	b=MeXwHEPR/0R1dNVkKsUXribVu8SvJUMmg040oEHyhgbB7fUI3XREQhuzKD7Tt9mW8n
	yabQQPrt+g1bfLZx5BO/iBXbqaVyX+xQXpgupPWLiI/pIGVIcPk3bzhW/ISg/aoZpXI4
	jVgury5VUjCr96biiXRgNymSnNQlzH1pt3mX/6VHv/Pn/VX0bDjiH0/J6XHEGDsdbC/S
	6gVwCYB3f9ZZT7aQlpq8hgDQ3SIxMfdyX4nIIT5GYNLvB5Plo5Cza6A7IIa+qVJlZEDG
	83Wk0DId514WboaKyaw2TDecc2M0qVaEwdHwfBoO55OsHKmwR5JNIl+ET3daTZdlxcr4
	l/hQ==
MIME-Version: 1.0
Received: by 10.224.195.195 with SMTP id ed3mr2631359qab.65.1335369579501;
	Wed, 25 Apr 2012 08:59:39 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Wed, 25 Apr 2012 08:59:39 -0700 (PDT)
In-Reply-To: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
Date: Wed, 25 Apr 2012 23:59:39 +0800
Message-ID: <CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Wed, 25 Apr 2012 15:59:52 -0000

On Wed, Apr 25, 2012 at 8:16 AM, Richard Chan <rspchan@starhub.net.sg> wrot=
e:
> I am interested in getting UEFI/PXE working using the EFI IP/TFTP
> stack as hacked versions of grub-legacy (e,g., Fedora 17). Is there
> any wisdom that the list would like to shed?
>
> 1. ON EFI platforms grub-legacy directly uses the =A0EFI TFTP stack and
> not its own i386-pc/TFTP stack.
> Network tftp-able files are referred to using the device (nd)
>
> It has a (nd) "network device" and pulls, for it's configuration file,
> (nd)/<UUID>
> (nd)/<mac address)
> (nd)/<IP address> reducing by the LS-Byte each time until finally
> (nd)/efidefault
>
> Subsequently, network tftp-able files, e.g. kernel, initrd are
> referred to using the (nd) device.
>
> 2. GRUB refers to TFTP-able files using the (pxe:<server>) device;
> these use the TFTP protocol which is implemented to the i386-pc TFTP
> stack.
>
> 3. Some questions: would it be better to have a totally new device
> name and protocol e.g. "(nd)" and "efitftp" so as not to clash with
> the i386-pc infrastructure?
>
> 4. File system behaviour: =A0grub-legacy (with #ifdef for EFI) creates a
> separate filesystem structure for EFI.
> * mounting the device always succeeds if the PXE stack is started
> * dir_open the files check using TFTP for the file size
> * read, for the first read (offset 0), the whole file is downloaded
> into to memory buffer
> subsequent reads read from memory
> Would these file =A0system semantics work for GRUB?
>
> 5. I have looked at the existing GRUB net+efinet stack. During my
> simple testing I have to be unaable to trigger the code path where
> grub populates the grub_net_structure from the UEFI PXE code. This
> occurs in grub_efi_net_config_real() =A0in
> grub-core/net/drivers/efi/efinet.c.
>
> When I do
> grub> insmod efinet
> grub> net_ls_cards
> grub> net_ls_addr
> I cannot see any information from the PXE boot (i.e. I have booted
> grub using UEFI PXE and I expected the efinet structures - at least
> one of the cards - to be populated from PXE).
>
> Nevertheless, since the UEFI/PXE stack works independently of Grub,
> would it be ok to bypass the whole grub/net/drivers infrastructure and
> use UEFI directly, as what grub-legacy currently does?
>
> Thanks in advance for any comments and advice.

Hi,

You should know that most UEFI implementation does not ship with
network drivers. Only some server machine and apple's efi have network
support. Although apple's firmware has snp driver, it doesn't have
tftp driver. So grub-legacy's method of relying on existing network
stack doesn't work very well in reality.

However, if you have an intel card, then you're in luck since intel
provides uefi driver download from their website, no other vendor
provides it as far as I know.

First, download intel driver from here:
http://downloadcenter.intel.com/Detail_Desc.aspx?agr=3DY&DwnldID=3D19186%20

Then, you need to start efi shell first, and use load command like this:

load E4404X3.efi (The latest version may have a different name)
load snp

Then load grub2 from efi shell, net_ls_cards should work now.

If you want the whole tftp stack, you need to load bc from efi shell as wel=
l.

load bc

snp and bc are compiled from edk source code, I can send you binary
copy if you don't know how to do it.

--=20
Best wishes
Bean

