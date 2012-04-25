Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMpuQ-0008NM-2I
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2012 20:16:38 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33000)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shihping.chan@gmail.com>) id 1SMpuM-0008MI-PE
	for grub-devel@gnu.org; Tue, 24 Apr 2012 20:16:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shihping.chan@gmail.com>) id 1SMpuK-0003IL-VB
	for grub-devel@gnu.org; Tue, 24 Apr 2012 20:16:34 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:45122)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shihping.chan@gmail.com>) id 1SMpuK-0003ID-OW
	for grub-devel@gnu.org; Tue, 24 Apr 2012 20:16:32 -0400
Received: by qcsd16 with SMTP id d16so847465qcs.0
	for <grub-devel@gnu.org>; Tue, 24 Apr 2012 17:16:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=0+jn47gEKtiJ8VLp3ByTlK4ObEYXtcBhgOjke/vhj74=;
	b=ENVPc4ox/7B/7trXzfr/ERm1nVvDDxzAvSkkH26oXUpR6JsYIIw7XKfpnXzo3VNPkh
	wGHhOkNMnzcZW29IMC9GxiQIB2NfC3wBg45n4tezI3nnD7mujsQDe4EYFsA4q12dBSHw
	MLDuSBX07ZnR88lv278IBu7Olxw9q53z41WhrK8dtfrBV5VWDYOa2P2bdnqNZVnRNih8
	uFSbMb4xRVXBblIdguibD+3ymXizzA7z6DvYaBYhP3kI/DP9IrY4Jcmmq3DCnyQKzv11
	UByYE4QKvhQ9pPEIn7xT3jZzjAu3K7HddWEvfEA7XilaQpfKaOhhoMDiPQcrFKziVJdo
	545g==
MIME-Version: 1.0
Received: by 10.224.78.198 with SMTP id m6mr665493qak.73.1335312990281; Tue,
	24 Apr 2012 17:16:30 -0700 (PDT)
Sender: shihping.chan@gmail.com
Received: by 10.229.165.7 with HTTP; Tue, 24 Apr 2012 17:16:30 -0700 (PDT)
Date: Wed, 25 Apr 2012 08:16:30 +0800
X-Google-Sender-Auth: sMJQfQRRrs83-nkoyyx81_aZ2o4
Message-ID: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
Subject: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Richard Chan <rspchan@starhub.net.sg>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Wed, 25 Apr 2012 00:16:36 -0000

I am interested in getting UEFI/PXE working using the EFI IP/TFTP
stack as hacked versions of grub-legacy (e,g., Fedora 17). Is there
any wisdom that the list would like to shed?

1. ON EFI platforms grub-legacy directly uses the  EFI TFTP stack and
not its own i386-pc/TFTP stack.
Network tftp-able files are referred to using the device (nd)

It has a (nd) "network device" and pulls, for it's configuration file,
(nd)/<UUID>
(nd)/<mac address)
(nd)/<IP address> reducing by the LS-Byte each time until finally
(nd)/efidefault

Subsequently, network tftp-able files, e.g. kernel, initrd are
referred to using the (nd) device.

2. GRUB refers to TFTP-able files using the (pxe:<server>) device;
these use the TFTP protocol which is implemented to the i386-pc TFTP
stack.

3. Some questions: would it be better to have a totally new device
name and protocol e.g. "(nd)" and "efitftp" so as not to clash with
the i386-pc infrastructure?

4. File system behaviour:  grub-legacy (with #ifdef for EFI) creates a
separate filesystem structure for EFI.
* mounting the device always succeeds if the PXE stack is started
* dir_open the files check using TFTP for the file size
* read, for the first read (offset 0), the whole file is downloaded
into to memory buffer
subsequent reads read from memory
Would these file  system semantics work for GRUB?

5. I have looked at the existing GRUB net+efinet stack. During my
simple testing I have to be unaable to trigger the code path where
grub populates the grub_net_structure from the UEFI PXE code. This
occurs in grub_efi_net_config_real()  in
grub-core/net/drivers/efi/efinet.c.

When I do
grub> insmod efinet
grub> net_ls_cards
grub> net_ls_addr
I cannot see any information from the PXE boot (i.e. I have booted
grub using UEFI PXE and I expected the efinet structures - at least
one of the cards - to be populated from PXE).

Nevertheless, since the UEFI/PXE stack works independently of Grub,
would it be ok to bypass the whole grub/net/drivers infrastructure and
use UEFI directly, as what grub-legacy currently does?

Thanks in advance for any comments and advice.

Richard

