Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh3hQ-0008DH-2H
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 11:49:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh3hN-0008CA-7D
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:49:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh3hI-00088y-EN
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:49:08 -0400
Received: from [199.232.76.173] (port=36547 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh3hI-00088r-8n
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:49:04 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:43150)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh3gx-0001Sk-JM
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:48:44 -0400
Received: by fxm26 with SMTP id 26so2002572fxm.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 08:48:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=wF11bCXKt0LF8flyKSFXtjW/eL8iJbrxVWdb0tpCtgc=;
	b=M3xGYv1+zOH1C2IRJ3l2SfXRVSmI8TiXEc/8Hmp8tbtXpCBl1W5aPUbaMexwuIE4r1
	lsaASdOn1yK6MbutDtdprHk1GkCJGS4o16oAUP7Pa2LR1CKEPNAFDso3ySDzJj/KZS9Y
	zmA9dT6ooHNj17hqlBwmfuwlQTD4FGqXVvi4U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Am2OJgazED1v14qJBTJSxhTomXxfq6q5jE7ZRZibukOrxLMmTApwDISNj9+JyUEor3
	iccpvpxI6Y4vCpheIfVVygYmykVL5nnQKZuqC68nk+BdwWxYv6nza1sOcHW7xWOnUWiG
	wYIwzC2bKVKFgRn577B7pcQG+TyMSGnxJ+e8o=
MIME-Version: 1.0
Received: by 10.204.7.88 with SMTP id c24mr1025703bkc.176.1251474522407; Fri, 
	28 Aug 2009 08:48:42 -0700 (PDT)
In-Reply-To: <1247954396.3416.62.camel@mj>
References: <d7ead6de0907170915s6727b7eatd2642a9edc94d674@mail.gmail.com>
	<20090718183255.GF8867@thorin> <1247954396.3416.62.camel@mj>
Date: Fri, 28 Aug 2009 17:48:42 +0200
Message-ID: <d7ead6de0908280848r678232e9y7f2181f923d6dfba@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015175885845a83900472359e79
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] change --enable-efiemu to --enable-efiemu64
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
X-List-Received-Date: Fri, 28 Aug 2009 15:49:10 -0000

--0015175885845a83900472359e79
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Sat, Jul 18, 2009 at 11:59 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Sat, 2009-07-18 at 20:32 +0200, Robert Millan wrote:
>> On Fri, Jul 17, 2009 at 06:15:57PM +0200, Vladimir 'phcoder' Serbinenko =
wrote:
>> > Like previously discussed efiemu32 can always be compiled hence this p=
atch
>>
>> This does a few more things than just toggle compile options. =A0Could y=
ou
>> split the patch?
>
> I second that.
>
> Also, we need to look at things from the users' point of view. =A0Users
> don't know what efiemu64 is and why it's so special that they are told
> about it at the of the configure output. =A0Why it is more important that
> efiemu32? =A0Why is efiemu64 only needed on the i386-pc platform?
>
> I believe efiemu64 is only more important from the implementation point
> of view, as it requires an additional test to be passed. =A0But most user=
s
> won't need efiemu64 at all.
>
> If we add efiemu compilation to the x86_64-efi support, efiemu32 will be
> special. =A0So it would be better to report something like "efiemu suppor=
t
> - 32-bit and 64-bit" if we care to report.
>
> I suggest that you google for "The Paradox of Choice". =A0Sure, there are
> difference between end users and those compiling GRUB from the sources,
> but you'll get the idea. =A0Sometimes we should make the choice.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0015175885845a83900472359e79
Content-Type: text/plain; charset=US-ASCII; name="efiemu64.diff"
Content-Disposition: attachment; filename="efiemu64.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyx3m28l0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBiMjc5ZjJmLi43OGJhYmZi
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTUgQEAK
IDIwMDktMDctMTcgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CUFsd2F5cyBjb21waWxlIGVmaWVtdTMyLm8KKworCSogTWFrZWZpbGUuaW4gKGVuYWJsZV9lZmll
bXUpOiBDaGFuZ2UgdG8gLi4uCisJKGVuYWJsZV9lZmllbXU2NCk6IC4uLiB0aGlzLgorCSogY29u
Zi9pMzg2LXBjLnJtayAoZWZpZW11MzIubyk6IEFsd2F5cyBjb21waWxlIHRoaXMgdGFyZ2V0LQor
CSogY29uZmlndXJlLmFjOiBDaGFuZ2UgZW5hYmxlLWVmaWVtdSB0byBlbmFibGUtZWZpZW11NjQu
CisJUmVzdHJpY3QgZWZpZW11IGNvbXBpbGF0aW9uIHRvIGkzODYtcGMuCisKKzIwMDktMDctMTcg
IFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KKwogCUZhbGwgYmFjayB0
byBlZmllbXUzMi5vIGlmIGVmaWVtdTY0Lm8gaXNuJ3QgYXZhaWxhYmxlLgogCiAJKiBjb25mL2kz
ODYtcGMucm1rIChlZmllbXVfbW9kX1NPVVJDRVMpOgpkaWZmIC0tZ2l0IGEvTWFrZWZpbGUuaW4g
Yi9NYWtlZmlsZS5pbgppbmRleCA4ZTJjZGM2Li41MmU3YWU2IDEwMDY0NAotLS0gYS9NYWtlZmls
ZS5pbgorKysgYi9NYWtlZmlsZS5pbgpAQCAtMTA2LDcgKzEwNiw3IEBAIGVuYWJsZV9ncnViX3Bl
MmVsZiA9IEBlbmFibGVfZ3J1Yl9wZTJlbGZACiBlbmFibGVfZ3J1Yl9ta2ZvbnQgPSBAZW5hYmxl
X2dydWJfbWtmb250QAogZnJlZXR5cGVfY2ZsYWdzID0gQGZyZWV0eXBlX2NmbGFnc0AKIGZyZWV0
eXBlX2xpYnMgPSBAZnJlZXR5cGVfbGlic0AKLWVuYWJsZV9lZmllbXUgPSBAZW5hYmxlX2VmaWVt
dUAKK2VuYWJsZV9lZmllbXU2NCA9IEBlbmFibGVfZWZpZW11NjRACiAKICMjIyBHZW5lcmFsIHZh
cmlhYmxlcy4KIApkaWZmIC0tZ2l0IGEvY29uZi9pMzg2LXBjLnJtayBiL2NvbmYvaTM4Ni1wYy5y
bWsKaW5kZXggODZiZGViNi4uNGIzNDNiNCAxMDA2NDQKLS0tIGEvY29uZi9pMzg2LXBjLnJtawor
KysgYi9jb25mL2kzODYtcGMucm1rCkBAIC0zOTgsOCArMzk4LDYgQEAgaGRwYXJtX21vZF9TT1VS
Q0VTID0gY29tbWFuZHMvaGRwYXJtLmMgbGliL2hleGR1bXAuYwogaGRwYXJtX21vZF9DRkxBR1Mg
PSAkKENPTU1PTl9DRkxBR1MpCiBoZHBhcm1fbW9kX0xERkxBR1MgPSAkKENPTU1PTl9MREZMQUdT
KQogCi1pZmVxICgkKGVuYWJsZV9lZmllbXUpLCB5ZXMpCi0KIGVmaWVtdTMyLm86IGVmaWVtdS9y
dW50aW1lL2VmaWVtdS5jICQoVEFSR0VUX09CSjJFTEYpCiAJLXJtIC1mICRACiBpZmVxICgkKFRB
UkdFVF9BUFBMRV9DQyksIDEpCkBAIC00MTIsNiArNDEwLDExIEBAIGVsc2UKIAlpZiB0ZXN0ICEg
LXogJChUQVJHRVRfT0JKMkVMRik7IHRoZW4gLi8kKFRBUkdFVF9PQkoyRUxGKSAkQCB8fCAocm0g
LWYgJEA7IGV4aXQgMSk7IGZpCiBlbmRpZgogCitDTEVBTkZJTEVTICs9IGVmaWVtdTMyLm8KK3Br
Z2xpYl9EQVRBICs9IGVmaWVtdTMyLm8KKworaWZlcSAoJChlbmFibGVfZWZpZW11NjQpLCB5ZXMp
CisKIGVmaWVtdTY0X2MubzogZWZpZW11L3J1bnRpbWUvZWZpZW11LmMKIGlmZXEgKCQoVEFSR0VU
X0FQUExFX0NDKSwgMSkKIAkkKFRBUkdFVF9DQykgLWMgLW02NCAtREFQUExFX0NDPTEgLURFTEY2
NCAtbyAkQCAtV2FsbCAtV2Vycm9yICQ8IC1ub3N0ZGxpYiAtbW5vLXJlZC16b25lIC1PMiAtSSQo
c3JjZGlyKS9lZmllbXUvcnVudGltZSAtSSQoc3JjZGlyKS9pbmNsdWRlIC1JaW5jbHVkZQpAQCAt
NDM5LDggKzQ0Miw4IEBAIGVsc2UKIAlpZiB0ZXN0ICEgLXogJChUQVJHRVRfT0JKMkVMRik7IHRo
ZW4gLi8kKFRBUkdFVF9PQkoyRUxGKSAkQCB8fCAocm0gLWYgJEA7IGV4aXQgMSk7IGZpCiBlbmRp
ZgogCi1DTEVBTkZJTEVTICs9IGVmaWVtdTMyLm8gZWZpZW11NjQubyBlZmllbXU2NF9jLm8gZWZp
ZW11NjRfcy5vCi1wa2dsaWJfREFUQSArPSBlZmllbXUzMi5vIGVmaWVtdTY0Lm8KK0NMRUFORklM
RVMgKz0gZWZpZW11NjQubyBlZmllbXU2NF9jLm8gZWZpZW11NjRfcy5vCitwa2dsaWJfREFUQSAr
PSBlZmllbXU2NC5vCiAKIGVuZGlmCiAKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZp
Z3VyZS5hYwppbmRleCA1NDliMzVjLi4zZDUzMTEzIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMK
KysrIGIvY29uZmlndXJlLmFjCkBAIC00MDgsMzMgKzQwOCwzNCBAQCBBSF9CT1RUT00oWyNpZiBk
ZWZpbmVkKF9faTM4Nl9fKSAmJiAhZGVmaW5lZChHUlVCX1VUSUwpCiAjZGVmaW5lIE5FU1RFRF9G
VU5DX0FUVFIKICNlbmRpZl0pCiAKLUFDX0FSR19FTkFCTEUoW2VmaWVtdV0sCi0JICAgICAgW0FT
X0hFTFBfU1RSSU5HKFstLWVuYWJsZS1lZmllbXVdLAotICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBbYnVpbGQgYW5kIGluc3RhbGwgdGhlIGVmaWVtdSBydW50aW1lcyAoZGVmYXVsdD1ndWVz
c2VkKV0pXSkKLWlmIHRlc3QgeCIkZW5hYmxlX2VmaWVtdSIgPSB4bm8gOyB0aGVuCi0gIGVmaWVt
dV9leGN1c2U9ImV4cGxpY2l0bHkgZGlzYWJsZWQiCi1maQotaWYgdGVzdCB4IiRlZmllbXVfZXhj
dXNlIiA9IHggOyB0aGVuCi0gIEFDX0NBQ0hFX0NIRUNLKFt3aGV0aGVyIG9wdGlvbnMgcmVxdWly
ZWQgZm9yIGVmaWVtdSB3b3JrXSwgZ3J1Yl9jdl9jY19lZmllbXUsIFsKK2lmIHRlc3QgIiR0YXJn
ZXRfY3B1Ii0iJHBsYXRmb3JtIiA9IGkzODYtcGM7IHRoZW4KK0FDX0FSR19FTkFCTEUoW2VmaWVt
dS1hbGxdLAorCSAgICAgIFtBU19IRUxQX1NUUklORyhbLS1lbmFibGUtZWZpZW11LWFsbF0sCisg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIFtidWlsZCBhbmQgaW5zdGFsbCB0aGUgYWxsIGVm
aWVtdSBydW50aW1lcyAoZGVmYXVsdD1ndWVzc2VkKV0pXSkKK2lmIHRlc3QgeCIkZW5hYmxlX2Vm
aWVtdV9hbGwiID0geG5vIDsgdGhlbgorICBlZmllbXVhbGxfZXhjdXNlPSJleHBsaWNpdGx5IGRp
c2FibGVkIgorZmkKK2lmIHRlc3QgeCIkZWZpZW11YWxsX2V4Y3VzZSIgPSB4IDsgdGhlbgorICBB
Q19DQUNIRV9DSEVDSyhbd2hldGhlciBvcHRpb25zIHJlcXVpcmVkIGZvciA2NC1iaXQgZWZpZW11
IHdvcmtdLCBncnViX2N2X2NjX2VmaWVtdTY0LCBbCiAgICAgQ0ZMQUdTPSIkQ0ZMQUdTIC1tNjQg
LW1jbW9kZWw9bGFyZ2UgLW1uby1yZWQtem9uZSAtbm9zdGRsaWIiCiAgICAgQUNfQ09NUElMRV9J
RkVMU0UoW0FDX0xBTkdfUFJPR1JBTShbW11dLCBbW11dKV0sCi0JCSAgICAgIFtncnViX2N2X2Nj
X2VmaWVtdT15ZXNdLAotCQkgICAgICBbZ3J1Yl9jdl9jY19lZmllbXU9bm9dKQorCQkgICAgICBb
Z3J1Yl9jdl9jY19lZmllbXU2ND15ZXNdLAorCQkgICAgICBbZ3J1Yl9jdl9jY19lZmllbXU2ND1u
b10pCiAgIF0pCi0gIGlmIHRlc3QgeCRncnViX2N2X2NjX2VmaWVtdSA9IHhubzsgdGhlbgotICAg
ICBlZmllbXVfZXhjdXNlPSJjYW5ub3QgY29tcGlsZSB3aXRoIC1tNjQgLW1jbW9kZWw9bGFyZ2Ug
LW1uby1yZWQtem9uZSAtbm9zdGRsaWIiCisgIGlmIHRlc3QgeCRncnViX2N2X2NjX2VmaWVtdTY0
ID0geG5vOyB0aGVuCisgICAgIGVmaWVtdWFsbF9leGN1c2U9ImNhbid0IGNvbXBpbGUgd2l0aCAt
bTY0IC1tY21vZGVsPWxhcmdlIC1tbm8tcmVkLXpvbmUgLW5vc3RkbGliIgogICBmaQogZmkKLWlm
IHRlc3QgeCIkZW5hYmxlX2VmaWVtdSIgPSB4eWVzICYmIHRlc3QgeCIkZWZpZW11X2V4Y3VzZSIg
IT0geCA7IHRoZW4KLSAgQUNfTVNHX0VSUk9SKFtlZmllbXUgcnVudGltZSB3YXMgZXhwbGljaXRs
eSByZXF1ZXN0ZWQgYnV0IGNhbid0IGJlIGNvbXBpbGVkXSkKK2lmIHRlc3QgeCIkZW5hYmxlX2Vm
aWVtdV9hbGwiID0geHllcyAmJiB0ZXN0IHgiJGVmaWVtdWFsbF9leGN1c2UiICE9IHggOyB0aGVu
CisgIEFDX01TR19FUlJPUihbQWxsIGVmaWVtdSBydW50aW1lIHdhcyBleHBsaWNpdGx5IHJlcXVl
c3RlZCBidXQgY2FuJ3QgYmUgY29tcGlsZWQuXSkKIGZpCi1pZiB0ZXN0IHgiJGVmaWVtdV9leGN1
c2UiID0geCA7IHRoZW4KLWVuYWJsZV9lZmllbXU9eWVzCitpZiB0ZXN0IHgiJGVmaWVtdWFsbF9l
eGN1c2UiID0geCA7IHRoZW4KK2VuYWJsZV9lZmllbXU2ND15ZXMKIGVsc2UKLWVuYWJsZV9lZmll
bXU9bm8KK2VuYWJsZV9lZmllbXU2ND1ubworZmkKK0FDX1NVQlNUKFtlbmFibGVfZWZpZW11NjRd
KQogZmkKLUFDX1NVQlNUKFtlbmFibGVfZWZpZW11XSkKLQogCiAjIFJlc3RvcmUgdGhlIGZsYWdz
LgogQ0M9IiR0bXBfQ0MiCkBAIC02MDMsMTAgKzYwNCwxMiBAQCBlY2hvIGdydWItcGUyZWxmIHdp
bGwgYmUgYnVpbHQgYnV0IG5vdCBpbnN0YWxsZWQKIGVsc2UKIGVjaG8gZ3J1Yi1wZTJlbGYgd2ls
bCBub3QgYmUgYnVpbHQKIGZpCi1pZiBbIHgiJGVmaWVtdV9leGN1c2UiID0geCBdOyB0aGVuCi1l
Y2hvIGVmaWVtdSBydW50aW1lOiBZZXMKK2lmIHRlc3QgIiR0YXJnZXRfY3B1Ii0iJHBsYXRmb3Jt
IiA9IGkzODYtcGM7IHRoZW4KK2lmIFsgeCIkZWZpZW11YWxsX2V4Y3VzZSIgPSB4IF07IHRoZW4K
K2VjaG8gQWxsIGVmaWVtdSBydW50aW1lczogWWVzCiBlbHNlCi1lY2hvIGVmaWVtdSBydW50aW1l
OiBObyAiKCRlZmllbXVfZXhjdXNlKSIKK2VjaG8gQWxsIGVmaWVtdSBydW50aW1lczogTm8gIigk
ZWZpZW11YWxsX2V4Y3VzZSkiCitmaQogZmkKIGlmIFsgeCIkZ3J1Yl9mc3Rlc3RfZXhjdXNlIiA9
IHggXTsgdGhlbgogZWNobyBncnViLWZzdGVzdDogWWVzCg==
--0015175885845a83900472359e79--


