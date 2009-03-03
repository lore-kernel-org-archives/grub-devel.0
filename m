Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LeX8c-00065G-8I
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2009 11:06:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LeX8a-000657-0Q
	for grub-devel@gnu.org; Tue, 03 Mar 2009 11:06:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LeX8X-00064v-M1
	for grub-devel@gnu.org; Tue, 03 Mar 2009 11:06:30 -0500
Received: from [199.232.76.173] (port=52147 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LeX8X-00064s-G5
	for grub-devel@gnu.org; Tue, 03 Mar 2009 11:06:29 -0500
Received: from ti-out-0910.google.com ([209.85.142.187]:44559)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LeX8W-0005Kk-P3
	for grub-devel@gnu.org; Tue, 03 Mar 2009 11:06:29 -0500
Received: by ti-out-0910.google.com with SMTP id j3so3024797tid.10
	for <grub-devel@gnu.org>; Tue, 03 Mar 2009 08:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=fPEkO0xg6O6NDWAhRkmB+58fcr49HDHVkpMndX0PKHU=;
	b=ZzgdDVRLtmRcFbTAw3hSDf4j3fUKJPr/67NkbU9MPLaVbUONdtf4/s18w4m63hge1h
	VZPy/5iie3xVaTd1CUkUmMgVCyBC9XhYoC81wXeqMamJbHeOQ5JnNwHZdgiDVLqvQ8EC
	Gtsf/CnDj29hxsYWVUhccTbwk3zYK131NuGN4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=rKDoj373T672k56dwN/wTJM1qfj7pTNJyCYV2vhinOeaJ6aW155EpJCpnDnsleD8ML
	2HKgMeCPzx13eKS0KK3FSMwcS8khprapQ8x0eVvquoMdz3OWJG+DYUZbyf6trsg0pGjh
	ttP3Wgzpf8Rh1BA3fOKycvOCgl45+fRd0lkbs=
MIME-Version: 1.0
Received: by 10.110.7.5 with SMTP id 5mr4296061tig.42.1236096383747; Tue, 03 
	Mar 2009 08:06:23 -0800 (PST)
In-Reply-To: <49AD43FB.8050708@gmail.com>
References: <ca0f59980903030622w1723bf2dx1858e1eb81fc1ccd@mail.gmail.com>
	<49AD43FB.8050708@gmail.com>
Date: Wed, 4 Mar 2009 00:06:23 +0800
Message-ID: <ca0f59980903030806o44856252h969a11d2d2dbcdad@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485f87056dc86bb0464391ddb
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: A serious stack issue caused by gcc optimization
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
X-List-Received-Date: Tue, 03 Mar 2009 16:06:32 -0000

--001485f87056dc86bb0464391ddb
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Tue, Mar 3, 2009 at 10:51 PM, phcoder <phcoder@gmail.com> wrote:
> Hello
> Have you tried -mno-red-zone? Here is an extract from man gcc:
> =A0 =A0 =A0 -mno-red-zone
> =A0 =A0 =A0 =A0 =A0 Do not use a so called red zone for x86-64 code. =A0T=
he red zone is
> =A0 =A0 =A0 =A0 =A0 mandated by the x86-64 ABI, it is a 128-byte area bey=
ond the
> =A0 =A0 =A0 =A0 =A0 location of the stack pointer that will not be modifi=
ed by signal
> =A0 =A0 =A0 =A0 =A0 or interrupt handlers and therefore can be used for t=
emporary data
> =A0 =A0 =A0 =A0 =A0 without adjusting the stack pointer. =A0The flag -mno=
-red-zone
> =A0 =A0 =A0 =A0 =A0 disables this red zone.

Hi,

Oh, thanks a lot, this option does the trick. Here is the patch file.

--=20
Bean

--001485f87056dc86bb0464391ddb
Content-Type: application/octet-stream; name="amd64_efi.diff"
Content-Disposition: attachment; filename="amd64_efi.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_frurv04k0

ZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCBmZDg5ZDMwLi5m
MDE2NmU4IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0z
MDgsNyArMzA4LDcgQEAgaWYgdGVzdCAieCR0YXJnZXRfbTY0IiA9IHgxOyB0aGVuCiAgIGlmIHRl
c3QgIngkZ3J1Yl9jdl9jY19tY21vZGVsIiA9IHhubzsgdGhlbgogICAgIEFDX01TR19FUlJPUihb
LW1jbW9kZWw9bGFyZ2Ugbm90IHN1cHBvcnRlZCwgdXBncmFkZSB5b3VyIGdjY10pCiAgIGZpCi0g
IFRBUkdFVF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tNjQgLW1jbW9kZWw9bGFyZ2UiCisgIFRB
UkdFVF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tNjQgLW1jbW9kZWw9bGFyZ2UgLW1uby1yZWQt
em9uZSIKICAgVEFSR0VUX0xERkxBR1M9IiRUQVJHRVRfTERGTEFHUyAtbTY0IgogZmkKIAo=
--001485f87056dc86bb0464391ddb--


