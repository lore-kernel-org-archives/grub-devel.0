Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfcPl-00069U-2a
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 12:29:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfcPj-000675-CA
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:28:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfcPd-00061n-5S
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:28:58 -0400
Received: from [199.232.76.173] (port=57958 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfcPc-00061Q-FW
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:28:52 -0400
Received: from rv-out-0708.google.com ([209.85.198.240]:36208)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MfcPb-0008NL-Tr
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:28:52 -0400
Received: by rv-out-0708.google.com with SMTP id f25so1073137rvb.6
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 09:28:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=dFKAGNi0gyNwL/Pdvaug/zRmFl/kwJdJ9S5oEl6ZdYY=;
	b=qH1rKEK9lOGXFXHLDrp1GEULpz7BBhMk1leZ4P37s5HMJF8mEFNhXbJqRA+IzgBSRu
	l6h0lL0/ZP9I1K/nu0LQig7hi9jgX8IBGNfnR8NFfcKPDsdPqhv6MIaAE0HNNfroPrdS
	ii74JMSra7CMGh9TwTj74rV93q8f2JvnyUp0E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=SQppc/VQbS3JYPcMzAnLYAlof3WMmsCmQh1y/h43mhGKWMRWmcRD+3/mVkfckXFjpo
	PvuKlZ3in0q3qQyFYZ/jKVbVv2k0U0o+f8Yoqjr0LIZxjYiN2ctldFubygiCEdY+nxVP
	HJWU4pbZUgUF3EjMONYvm/N0mD2tikULOToZM=
MIME-Version: 1.0
Received: by 10.140.140.3 with SMTP id n3mr2244124rvd.269.1251131330270; Mon, 
	24 Aug 2009 09:28:50 -0700 (PDT)
In-Reply-To: <20090823111005.GA7578@thorin>
References: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
	<20090817134639.GJ32551@thorin>
	<ca0f59980908180626y644dd5b9idc64e0f424fb11ba@mail.gmail.com>
	<20090819152224.GD7859@thorin> <20090823110755.GN4130@thorin>
	<20090823111005.GA7578@thorin>
Date: Tue, 25 Aug 2009 00:28:50 +0800
Message-ID: <ca0f59980908240928h2f1820d9iff86686ac1d6a889@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] FB driver for EFI
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Aug 2009 16:28:59 -0000

Hi,

Update: Add double buffer support for efi fb.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


