Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zmwnj-0007fm-4o
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2015 00:39:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34110)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <afish@apple.com>) id 1Zmr5v-0003rx-DD
	for grub-devel@gnu.org; Thu, 15 Oct 2015 18:33:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <afish@apple.com>) id 1Zmr5r-0000ld-Am
	for grub-devel@gnu.org; Thu, 15 Oct 2015 18:33:55 -0400
Received: from mail-out5.apple.com ([17.151.62.27]:59050
	helo=mail-in5.apple.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <afish@apple.com>) id 1Zmr5q-0000il-VS
	for grub-devel@gnu.org; Thu, 15 Oct 2015 18:33:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; d=apple.com; s=mailout2048s;
	c=relaxed/simple; 
	q=dns/txt; i=@apple.com; t=1444948427; x=2308862027;
	h=From:Sender:Reply-To:Subject:Date:Message-id:To:Cc:MIME-version:Content-type:
	Content-transfer-encoding:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-reply-to:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=/ufKAwEMvUccUli0Cb0GLyS8oeNETP2q9Y0CVYQ180k=;
	b=lCkV6wvrMxoVH7iW0AUczrjpFq+uI2ZxRsbjf5MMbi2Yh1c1wVebBIC6M9R5EjBV
	JL2ksT40hh0Rifb58rNAFdaQIdbrYqq+YJETiom3buzYP7xKn2ZlQpjgdIzoXNXk
	E8ui0T0SxZHjyKSn/61N7RMPU3R3uIypfeTYSPIIWADbdRBpsXVhNu6lohlPHgPB
	NaCuGGl06b+vu6qMb1EOOUqGBFwhH4Z65e5xCNp7m+20hExqUUXI4g1eUbPmA9VP
	P8psYIjctB6DHImxeVgp/b+FisTe4d6L+1DVS9Eahr1RxLcJ9ej5id6pjOFpC4A+
	MgVxTLRl3JYcxGyAIhe1xw==;
Received: from relay3.apple.com (relay3.apple.com [17.128.113.83])
	by mail-in5.apple.com (Apple Secure Mail Relay) with SMTP id
	80.E0.15870.BC920265; Thu, 15 Oct 2015 15:33:47 -0700 (PDT)
X-AuditID: 11973e13-f798c6d000003dfe-ed-562029cbdbbb
Received: from cilantro.apple.com (cilantro.apple.com [17.128.115.18])
	(using TLS with cipher RC4-MD5 (128/128 bits))
	(Client did not present a certificate)
	by relay3.apple.com (Apple SCV relay) with SMTP id 1B.73.05180.BC920265;
	Thu, 15 Oct 2015 15:33:47 -0700 (PDT)
Received: from [17.153.89.92] (unknown [17.153.89.92])
	by cilantro.apple.com (Oracle Communications Messaging Server
	7.0.5.30.0 64bit (built Oct 22 2013)) with ESMTPSA id
	<0NWA00LT19C7RS30@cilantro.apple.com> for
	grub-devel@gnu.org; Thu, 15 Oct 2015 15:33:47 -0700 (PDT)
Sender: afish@apple.com
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 9.0 \(3094\))
Subject: Re: [edk2] [grub PATCH] efinet: disable MNP background polling
From: Andrew Fish <afish@apple.com>
In-reply-to: <561FED1C.7050801@redhat.com>
Date: Thu, 15 Oct 2015 15:33:45 -0700
Content-transfer-encoding: quoted-printable
Message-id: <D2A5864B-2755-467A-928D-25528317C3E2@apple.com>
References: <20151001.182655.371384337.d.hatayama@jp.fujitsu.com>
	<560D1E07.3090902@redhat.com>
	<20151013214919.GA6140@router-fw-old.local.net-space.pl>
	<561D83E9.6050703@redhat.com>
	<BC0C045B0E2A584CA4575E779FA2C12A0A958734@SHSMSX104.ccr.corp.intel.com>
	<20151014110847.GQ6226@olila.local.net-space.pl>
	<1BAD7DA9-D60E-4743-9143-3327989DF6B6@oracle.com>
	<BC0C045B0E2A584CA4575E779FA2C12A0A958E2F@SHSMSX104.ccr.corp.intel.com>
	<561FED1C.7050801@redhat.com>
To: Laszlo Ersek <lersek@redhat.com>
X-Mailer: Apple Mail (2.3094)
X-Brightmail-Tracker: H4sIAAAAAAAAA+NgFtrDLMWRmVeSWpSXmKPExsUi2FAYrHtaUyHMYMFpS4u5e7YzOTB6tE0z
	C2CM4rJJSc3JLEst0rdL4MrYc7iPqaDHsOJ59xnWBsaj6l2MnBwSAiYSl9t3M0LYYhIX7q1n
	62Lk4hAS2Mso8WZ3IwtM0fOji5hAbCGBiUwS3V/iIYqmMEl8f/AUrFtYQFzi3ZlNzF2MHBzM
	AuoSU6bkgoR5BfQkLk3ZCFXiLvH01QNWEJtNQFlixfwP7CA2p4CWxOwrz8FsFgFViVsre5hB
	bGaBeUwSU37aQ9jaEk/eXWCFmGkj0bhhJgvEDdeZJeY96wNrEBFQkZg94QETxNGyEre+rmYH
	KZIQWMAmsbzlLfMERpFZCPfNQnLfLCQ7FjAyr2IUyk3MzNHNzDPVSywoyEnVS87P3cQICu7p
	dsI7GE+vsjrEKMDBqMTDe+KBXJgQa2JZcWXuIUZpDhYlcd71j4BCAumJJanZqakFqUXxRaU5
	qcWHGJk4OKUaGHV1GcMP/32W1Hxlql1fXfGBwx3O7peXiW9uPSu8bev+mfO6PJjiLDQz8h65
	Zy3OLtY8ln4wnW31rzWrrgkvYlnKOe2bs/+0zJqVDyo3nP5Sx/1cbAfbrTlzfXkWmCvy/XHV
	6lzjdPL/Sr7jTl5/eTw8kkK1xQVTT2xT/Lp+2TtWs2Maa2/e2qLEUpyRaKjFXFScCABmsO/V
	TwIAAA==
X-Brightmail-Tracker: H4sIAAAAAAAAA+NgFvrOLMWRmVeSWpSXmKPExsUi2FAspHtaUyHM4Mk8M4u5e7YzOTB6tE0z
	C2CM4rJJSc3JLEst0rdL4MrYc7iPqaDHsOJ59xnWBsaj6l2MnBwSAiYSz48uYoKwxSQu3FvP
	BmILCUxkkuj+Et/FyAVkT2GS+P7gKSNIQlhAXOLdmU3MXYwcHMwC6hJTpuSChHkF9CQuTdkI
	VeIu8fTVA1YQm01AWWLF/A/sIDangJbE7CvPwWwWAVWJWyt7mEFsZoF5TBJTftpD2NoST95d
	YIWYaSPRuGEmC8QN15kl5j3rA2sQEVCRmD3hAdTRshK3vq5mn8AoOAvhpFlITpqFZOwCRuZV
	jAJFqTmJlcZ6iQUFOal6yfm5mxjBwVgYvIPxzzKrQ4wCHIxKPLwnHsiFCbEmlhVX5h5ilOBg
	VhLhvcOmECbEm5JYWZValB9fVJqTWnyIMRnomYnMUqLJ+cBIySuJNzQxMTAxNjYzNjY3MSdN
	WEmcV7NfNkxIID2xJDU7NbUgtQhmCxMHp1QDo2DegoMJQfY/fRh+hP67m+0ZHdlrnx8fdEFi
	9tbzVWwT225u4Y3f3rbnktmuyR6/Pt75YXktKKfk++ZvK9s11T5ffqJWZLtrJfcxB3kL6Tub
	RNSy2e9mf8v+LnWiRrNP/Y6c6oGPt1tvfpbiss3YYRMjotnWfT/9TcRErZmxzYdrsnbZvj0w
	X4mlOCPRUIu5qDgRAFTAAHSKAgAA
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 17.151.62.27
X-Mailman-Approved-At: Fri, 16 Oct 2015 00:39:29 -0400
Cc: The development of GNU GRUB <grub-devel@gnu.org>, "Ye,
	Ting" <ting.ye@intel.com>, edk2-devel-01 <edk2-devel@ml01.01.org>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"glin@suse.com" <glin@suse.com>, Seth Goldberg <seth.goldberg@oracle.com>,
	Mark Salter <msalter@redhat.com>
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
X-List-Received-Date: Thu, 15 Oct 2015 22:33:57 -0000


> On Oct 15, 2015, at 11:14 AM, Laszlo Ersek <lersek@redhat.com> wrote:
>=20
> On 10/15/15 04:11, Ye, Ting wrote:
>> So the current problem is:
>> GRUB wants to EXCLUSIVE open SNP, though if other application/driver =
already opens SNP with EXCLUSIVE attribute, the GRUB would fail. =
According to UEFI spec V2.5 page 182,=20
>> 	If Attributes is BY_DRIVER , BY_DRIVER|EXCLUSIVE, or EXCLUSIVE, =
and there are any items on the open list of the protocol interface with =
an attribute of EXCLUSIVE or BY_DRIVER|EXCLUSIVE, then EFI_ACCESS_DENIED =
is returned.
>>=20
>> My question is: who will EXCLUSIVE open SNP before GRUB? Why it =
EXCLUSIVE opens SNP and NOT close SNP protocol before handover to GRUB?
>=20
> Right; when an app is done using the SNP instance and intends to pass
> control to another app for good, it should close the protocol first --
> same as it is expected to release memory.
>=20
> ... I wonder if these problems are rooted in an "outdated" pre-OS view
> of system resources. I assume that before UEFI, pre-OS applications =
used
> to think to own all of those resources, and no real life-cycle
> management was done. I don't know if that's the case, but if it is, =
it's
> not compatible with UEFI. With UEFI in the picture, there are =
resources
> that need to be tracked and handled cooperatively between unrelated /
> independent applications. Each single app needs to be prudent about
> resource management.
>=20

=46rom an EFI history point of view EXCLUSIVE was not intended for =
=E2=80=9Cevery day=E2=80=9D use.  EXCLUSIVE exists to solve the problem =
of how do you format a hard drive, or run diagnostics on a hard drive =
that could break the file system driver etc.=20

The EFI Driver Model, lets you connect and disconnect, drivers as =
needed. The EFI networking stack supports the EFI Manged Network =
Protocol to help manage the network stack configuration. This is what =
was intended for normal operation.=20

I=E2=80=99m just guessing but the iPXE developers have to deal with =
multiple environments (Legacy BIOS, EFI, =E2=80=A6) and probably picked =
a path that allowed all these =E2=80=9Cworlds=E2=80=9D to have a similar =
code flow. So the EFI OpenProtocol  EXCLUSIVE probably mapped into the =
other flows where iPXE just takes over. If you are maintaining a complex =
networking stack (iPXE) trying to make it as common as possible in all =
its various ports does not seem like an unreasonable goal, but you might =
not end up with the ideal implementation for each environment.=20

Thanks,

Andrew Fish

> Laszlo
>=20
>> 	 For information, the MNP driver in UEFI network stack will open =
SNP with attribute 'BY_DRIVER', without EXCLUSIVE.
>>=20
>> In my opinion, if it is a bug in other stuff GRUB can't handle, and
>> GRUB needs to EXCLUSIVE open SNP, one alternative is the GRUG uses
>> OpenProtocolInformation() to retrieve the list of agents that
>> currently EXCLUSIVE opened SNP, then calls CloseProtocol() to close
>> the opened protocol. If it is the case that GRUB and 'other stuff'
>> both need the network operation and would like to keep EXCLUSIVE open
>> SNP by intention, a MNP solution should be involved since SNP can't
>> support multiple access to use the network interface at the same
>> time.
>=20
>>=20
>>=20
>> Best Regards,
>> Ye Ting
>>=20
>>=20
>> -----Original Message-----
>> From: Seth Goldberg [mailto:seth.goldberg@oracle.com]=20
>> Sent: Wednesday, October 14, 2015 11:39 PM
>> To: The development of GNU GRUB
>> Cc: Ye, Ting; arvidjaar@gmail.com; edk2-devel-01; glin@suse.com; Mark =
Salter; Laszlo Ersek
>> Subject: Re: [edk2] [grub PATCH] efinet: disable MNP background =
polling
>>=20
>>=20
>>=20
>>> On Oct 14, 2015, at 4:08 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>>>=20
>>>> On Wed, Oct 14, 2015 at 05:19:32AM +0000, Ye, Ting wrote:
>>>> Hi all,
>>>>=20
>>>> If I understand the issue correctly, I don't quite agree that UEFI
>>>> spec is imprecise about SNP constraints described as following.
>>>> The "constraint" described here is that the grub should use =
attribute
>>>> "EXCLUSIVE" to open SNP protocol to gain exclusive access. This =
usage
>>>> is clearly described in page 184, chapter 6.3 =
EFI_BOOT_SERVICES.OpenProtocol().
>>>>=20
>>>> EXCLUSIVE        Used by applications to gain exclusive access to a =
protocol interface.
>>>>           If any drivers have the protocol interface opened with an =
attribute of BY_DRIVER,
>>>>           then an attempt will be made to remove them by calling =
the driver's Stop() function.
>>>>=20
>>>> The grub code should not assume that the SNP is not occupied by =
other
>>>> drivers, instead, it should use EXCLUSIVE to open SNP protocol, or =
to
>>>> be more precise, use OpenProtocolInformation() to check whether SNP =
is
>>>> already opened by other driver, then decide whether need to use =
EXCLUSIVE
>>>> to disconnect the other drivers. This is the typical usage for all =
UEFI
>>>> protocol, not particular constraints to SNP protocol.
>>>=20
>>> Looks good! Great! However, it looks that we still have a problem if =
somebody
>>> opens SNP in EXCLUSIVE mode. Then GRUB2 SNP open will fail according =
to UEFI spec.
>>> Sadly we do not have a control on other stuff and one day our =
approach may fail
>>> because somebody decided to open SNP in EXCLUSIVE mode in e.g. a =
driver. Does
>>> it mean that migration to MNP is one sensible solution for our =
problems? As I know
>>> this is huge overhaul, so, we should think twice before choosing =
that way.
>>=20
>>=20
>>   Then it is fortunate that when I wrote the MNP implementation that =
we ship with Oracle Solaris 11.2, that I tested it on many thousands of =
systems as well as on new UEFI implementations at the UEFI Plugfest ;).
>>=20
>>  --S
>>=20
>>=20
>>=20
>>>=20
>>> Daniel
>>>=20
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> _______________________________________________
> edk2-devel mailing list
> edk2-devel@lists.01.org
> https://lists.01.org/mailman/listinfo/edk2-devel


