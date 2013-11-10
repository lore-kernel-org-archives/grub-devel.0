Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfWIz-00012T-S6
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 09:48:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39686)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfWIt-00011r-Bl
	for grub-devel@gnu.org; Sun, 10 Nov 2013 09:48:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfWIm-0006yL-Rh
	for grub-devel@gnu.org; Sun, 10 Nov 2013 09:47:55 -0500
Received: from mail-ee0-x236.google.com ([2a00:1450:4013:c00::236]:40799)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfWIm-0006y6-Fd
	for grub-devel@gnu.org; Sun, 10 Nov 2013 09:47:48 -0500
Received: by mail-ee0-f54.google.com with SMTP id c50so1948392eek.13
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 06:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=KBub3pmY6166NkM/OV9zONZ9SRJWIUwa0H/ShbgtblQ=;
	b=kOO17+JEL/ZsaRVkCaDh5M4+qEHMkkRELjgmvcFRrEQ98mqEr4HQXmV8JQQ9GQuOwi
	R38s6eBToSEdro65+w4ZOBKyurjVOAsJ57GGQFEuls97DHnx20e20/MB3iqTFRYQyJx5
	RPQE8b8ZL9wKRWhUnWXkSUzAFmQgTnGX+dtpVzGwI0Uzq9wAqTaIuW/ir5tqx9NxoSL+
	hZEZ7LzdONgItlLLDV/9pqVaD30GVDwd0A1iQhxcvPLAfrNNUe6L1B6UF7htIdhUonCN
	TM6gVQX9lY5zuLeWUBdxHzQnsb+8qvX+zmb5eIOCFrEVi+KENofosTsd4H0YxQ5AqNaE
	lHSw==
X-Received: by 10.15.31.9 with SMTP id x9mr2921373eeu.53.1384094867457;
	Sun, 10 Nov 2013 06:47:47 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id h8sm50058932eew.16.2013.11.10.06.47.46
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 10 Nov 2013 06:47:46 -0800 (PST)
Message-ID: <527F9C90.7000404@gmail.com>
Date: Sun, 10 Nov 2013 15:47:44 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTskv1k5OUY3kAP4afLk6srz6p4EayPhbb_n_JrxaTUrv_Sg@mail.gmail.com>
	<CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
	<CAPSTsktsH6STCjmf+ALUZJydk7yhoSMnLjV2A-5tfPwWns5MRg@mail.gmail.com>
	<CAPSTsksNYQqi_ReucG3bV0Us0n8QKtL6HPg4QqrUTNLSK6vKtA@mail.gmail.com>
	<CAPSTsktb6iCGQJSpWCqHgJZrHtYAY99eJ3j8ggvRHUecSsU4GA@mail.gmail.com>
	<20131110144146.5f2ec500@opensuse.site>
In-Reply-To: <20131110144146.5f2ec500@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2OLMRMEPWPNOWEBCSKVXV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::236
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
X-List-Received-Date: Sun, 10 Nov 2013 14:48:00 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2OLMRMEPWPNOWEBCSKVXV
Content-Type: multipart/mixed;
 boundary="------------040009090205080801060107"

This is a multi-part message in MIME format.
--------------040009090205080801060107
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.11.2013 11:41, Andrey Borzenkov wrote:
> =D0=92 Sun, 10 Nov 2013 12:28:50 +0200
> Beeblebrox <zaphod@berentweb.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>>> Did you rerun ./autogen.sh?
>> I ran gmake clean and cleaned all conig**** folders, then re-started
>> from scratch.
>>
>=20
> It would be more clean to start in new directory. If you build inside
> source tree, use "git clean -d -x -f" to remove everything not in GIT
> repo and start anew with autogen.sh.
>=20
>>>> What is the value of your target_os ?
>> Build, host & target are all the same. I tried setting all 3 as
>> i386-freebsd for one of my runs, but that did not work.
>> Otherwise, I did not set it in the configure command, as I expect the
>> build should be able to identify the target on its own. Is this
>> incorrect?
>>
>=20
> Try explicit --target i386-freebsd. It is always possible that
> autoconfiguration fails.
It shows that we can't rely on target_os for available linking formats.
Probably we should try different formats until we find one that works
like in attached patch
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20


--------------040009090205080801060107
Content-Type: application/x-patch;
 name="link.diff"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="link.diff"

ZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCA1NzlhY2I4
Li4yNjFjNTkwIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFj
CkBAIC02MDQsNTEgKzYwNCwxNSBAQCBpZiB0ZXN0ICJ4JGdydWJfY3ZfY2NfZm5vX2FzeW5j
aHJvbm91c191bndpbmRfdGFibGVzIiA9IHh5ZXM7IHRoZW4KIGZpCiAKIGdydWJfYXBwbGVf
dGFyZ2V0X2NjCi1pZiB0ZXN0IHgkZ3J1Yl9jdl9hcHBsZV90YXJnZXRfY2MgPSB4eWVzIDsg
dGhlbgotICBUQVJHRVRfQVBQTEVfQ0M9MQotICBBQ19DSEVDS19QUk9HKFtUQVJHRVRfT0JK
Q09OVl0sIFtvYmpjb252XSwgW29iamNvbnZdLCBbXSkKLSAgaWYgdGVzdCAieCRUQVJHRVRf
T0JKQ09OViIgPSB4IDsgdGhlbgotICAgICBBQ19DSEVDS19QUk9HKFtUQVJHRVRfT0JKQ09O
Vl0sIFtvYmpjb252XSwgWy4vb2JqY29udl0sIFtdLCBbLl0pCi0gIGZpCi0gIGlmIHRlc3Qg
IngkVEFSR0VUX09CSkNPTlYiID0geCA7IHRoZW4KLSAgICBBQ19NU0dfRVJST1IoW29iamNv
bnYgbm90IGZvdW5kIHdoaWNoIGlzIHJlcXVpcmVkIHdoZW4gYnVpbGRpbmcgd2l0aCBhcHBs
ZSBjb21waWxlcl0pCi0gIGZpCi0gIFRBUkdFVF9JTUdfTERTQ1JJUFQ9Ci0gIFRBUkdFVF9J
TUdfQ0ZMQUdTPSItc3RhdGljIgotICBUQVJHRVRfSU1HX0xERkxBR1M9Jy1ub3N0ZGxpYiAt
c3RhdGljIC1XbCwtcHJlbG9hZCAtV2wsLXNlZ2FsaWduLDIwJwotICBUQVJHRVRfSU1HX0xE
RkxBR1NfQUM9Jy1ub3N0ZGxpYiAtc3RhdGljIC1XbCwtcHJlbG9hZCAtV2wsLXNlZ2FsaWdu
LDIwJwotICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwtaW1hZ2VfYmFzZSIKLSAgVEFS
R0VUX0xERkxBR1NfT0xETUFHSUM9IiIKLWVsc2UKLSAgVEFSR0VUX0FQUExFX0NDPTAKLSAg
VEFSR0VUX0xERkxBR1NfT0xETUFHSUM9Ii1XbCwtTiIKLSMgVXNlIGxpbmtlciBzY3JpcHQg
aWYgcHJlc2VudCwgb3RoZXJ3aXNlIHVzZSBidWlsdGluIC1OIHNjcmlwdC4KLWlmIHRlc3Qg
LWYgIiR7c3JjZGlyfS8ke2dydWJfY29yZWRpcn0vY29uZi8ke3RhcmdldF9jcHV9LSR7cGxh
dGZvcm19LSR7dGFyZ2V0X29zfS1pbWctbGQuc2MiOyB0aGVuCi0gIFRBUkdFVF9JTUdfTERT
Q1JJUFQ9JyQodG9wX3NyY2RpciknIi8ke2dydWJfY29yZWRpcn0vY29uZi8ke3RhcmdldF9j
cHV9LSR7cGxhdGZvcm19LSR7dGFyZ2V0X29zfS1pbWctbGQuc2MiCi0gIFRBUkdFVF9JTUdf
TERGTEFHUz0iLVdsLC1UJHtUQVJHRVRfSU1HX0xEU0NSSVBUfSIKLSAgVEFSR0VUX0lNR19M
REZMQUdTX0FDPSItV2wsLVQke3NyY2Rpcn0vJHtncnViX2NvcmVkaXJ9L2NvbmYvJHt0YXJn
ZXRfY3B1fS0ke3BsYXRmb3JtfS0ke3RhcmdldF9vc30taW1nLWxkLnNjIgotICBUQVJHRVRf
SU1HX0JBU0VfTERPUFQ9Ii1XbCwtVHRleHQiCi1lbHNlCi0gIFRBUkdFVF9JTUdfTERTQ1JJ
UFQ9Ci0gIFRBUkdFVF9JTUdfTERGTEFHUz0nLVdsLC1OJwotICBUQVJHRVRfSU1HX0xERkxB
R1NfQUM9Jy1XbCwtTicKLSAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0Igot
ZmkKLVRBUkdFVF9JTUdfQ0ZMQUdTPQotZmkKLQotQUNfU1VCU1QoVEFSR0VUX0xERkxBR1Nf
T0xETUFHSUMpCiAKICMgRm9yIHBsYXRmb3JtcyB3aGVyZSBFTEYgaXMgbm90IHRoZSBkZWZh
dWx0IGxpbmsgZm9ybWF0LgotQUNfTVNHX0NIRUNLSU5HKFtmb3IgY29tbWFuZCB0byBjb252
ZXJ0IG1vZHVsZSB0byBFTEYgZm9ybWF0XSkKIGNhc2UgIiR7dGFyZ2V0X29zfSIgaW4KLSAg
Y3lnd2luKSBUQVJHRVRfT0JKMkVMRj0nLi9idWlsZC1ncnViLXBlMmVsZic7CisgIGN5Z3dp
bikKICMgRklYTUU6IHB1dCBwcm9wZXIgdGVzdCBoZXJlCiAgIE5FRURfUkVHSVNURVJfRlJB
TUVfSU5GTz0xCiAgIDs7CiAgICopIE5FRURfUkVHSVNURVJfRlJBTUVfSU5GTz0wIDs7CiBl
c2FjCi1BQ19NU0dfUkVTVUxUKFskVEFSR0VUX09CSjJFTEZdKQogCiAKIEFDX0FSR19FTkFC
TEUoW2VmaWVtdV0sCkBAIC02ODcsNDIgKzY1MSw3MSBAQCBlbmFibGVfZWZpZW11PW5vCiBm
aQogQUNfU1VCU1QoW2VuYWJsZV9lZmllbXVdKQogCi1jYXNlICIkdGFyZ2V0X29zIiBpbgot
ICBjeWd3aW4pCi0gICAgOzsKLSAgZnJlZWJzZCB8IGtmcmVlYnNkKi1nbnUpCi0gICAgaWYg
dGVzdCB4IiR0YXJnZXRfY3B1IiA9IHhpMzg2OyB0aGVuCi0gICAgICBUQVJHRVRfTERGTEFH
Uz0iJFRBUkdFVF9MREZMQUdTIC1XbCwtbWVsZl9pMzg2X2Zic2QiCi0gICAgZmkKLSAgICBp
ZiB0ZXN0IHgiJHRhcmdldF9jcHUiID0geHg4Nl82NDsgdGhlbgotICAgICAgVEFSR0VUX0xE
RkxBR1M9IiRUQVJHRVRfTERGTEFHUyAtV2wsLW1lbGZfeDg2XzY0X2Zic2QiCi0gICAgZmkK
LSAgICA7OwotICBvcGVuYnNkKikKLSAgICBpZiB0ZXN0IHgiJHRhcmdldF9jcHUiID0geGkz
ODY7IHRoZW4KLSAgICAgIFRBUkdFVF9MREZMQUdTPSIkVEFSR0VUX0xERkxBR1MgLVdsLC1t
ZWxmX2kzODZfb2JzZCIKLSAgICBmaQotICAgIGlmIHRlc3QgeCIkdGFyZ2V0X2NwdSIgPSB4
eDg2XzY0OyB0aGVuCi0gICAgICBUQVJHRVRfTERGTEFHUz0iJFRBUkdFVF9MREZMQUdTIC1X
bCwtbWVsZl94ODZfNjRfb2JzZCIKLSAgICBmaQotICAgIDs7Ci0gIGhhaWt1KikKLSAgICBp
ZiB0ZXN0IHgiJHRhcmdldF9jcHUiID0geGkzODY7IHRoZW4KLSAgICAgIFRBUkdFVF9MREZM
QUdTPSIkVEFSR0VUX0xERkxBR1MgLVdsLC1tZWxmX2kzODZfaGFpa3UiCi0gICAgZmkKLSAg
ICBpZiB0ZXN0IHgiJHRhcmdldF9jcHUiID0geHg4Nl82NDsgdGhlbgotICAgICAgVEFSR0VU
X0xERkxBR1M9IiRUQVJHRVRfTERGTEFHUyAtV2wsLW1lbGZfeDg2XzY0X2hhaWt1IgotICAg
IGZpCi0gICAgOzsKLSAgKikKLSAgICBpZiB0ZXN0IHgiJHRhcmdldF9jcHUiID0geGkzODY7
IHRoZW4KLSAgICAgIFRBUkdFVF9MREZMQUdTPSIkVEFSR0VUX0xERkxBR1MgLVdsLC1tZWxm
X2kzODYiCi0gICAgZmkKLSAgICBpZiB0ZXN0IHgiJHRhcmdldF9jcHUiID0geHg4Nl82NDsg
dGhlbgotICAgICAgVEFSR0VUX0xERkxBR1M9IiRUQVJHRVRfTERGTEFHUyAtV2wsLW1lbGZf
eDg2XzY0IgotICAgIGZpCi0gICAgOzsKLWVzYWMKK0NGTEFHUz0iJFRBUkdFVF9DRkxBR1Mi
CisKK2lmIHRlc3QgeCIkdGFyZ2V0X2NwdSIgPSB4aTM4NiB8fCB0ZXN0IHgiJHRhcmdldF9j
cHUiID0geHg4Nl82NDsgdGhlbgorICBBQ19DQUNIRV9DSEVDSyhbZm9yIGxpbmtpbmcgZm9y
bWF0XSwgW2dydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0XSwgWworICAgIGdydWJfY3Zf
dGFyZ2V0X2NjX2xpbmtfZm9ybWF0PXVua25vd24KKyAgICBmb3IgZm9ybWF0IGluIGVsZl8k
e3RhcmdldF9jcHV9ICBlbGZfJHt0YXJnZXRfY3B1fV9mYnNkIGVsZl8ke3RhcmdldF9jcHV9
X29ic2QgZWxmXyR7dGFyZ2V0X2NwdX1faGFpa3UgJHt0YXJnZXRfY3B1fXBlICR7dGFyZ2V0
X2NwdX1fbWFjaG87IGRvCisgICAgICBpZiB0ZXN0IHgke3RhcmdldF9jcHV9ID0geHg4Nl82
NCAmJiB0ZXN0IHgkZm9ybWF0ID0geCR7dGFyZ2V0X2NwdX1wZTsgdGhlbgorICAgICAgICBj
b250aW51ZQorICAgICAgZmkKKyAgICAgIExERkxBR1M9IiRUQVJHRVRfTERGTEFHUyAtV2ws
LW0kZm9ybWF0IC1ub3N0ZGxpYiIKKyAgICAgIEFDX0xJTktfSUZFTFNFKFtBQ19MQU5HX1BS
T0dSQU0oW1t2b2lkIF9zdGFydCAodm9pZCkge307CisgICAgICB2b2lkIHN0YXJ0ICh2b2lk
KSB7fTsKKyAgICAgIHZvaWQgX19zdGFydCAodm9pZCkge307CisgICAgICBdXSwgW1tdXSld
LCBbZmxhZz0xXSwgW10pCisgICAgICBpZiB0ZXN0IHgiJGZsYWciID0geDE7IHRoZW4KKyAg
ICAgICAgZ3J1Yl9jdl90YXJnZXRfY2NfbGlua19mb3JtYXQ9IiRmb3JtYXQiCisJYnJlYWs7
CisgICAgICBmaQorICAgIGRvbmVdKQorICBpZiB0ZXN0IHgiJGdydWJfY3ZfdGFyZ2V0X2Nj
X2xpbmtfZm9ybWF0IiA9IHh1bmtub3duOyB0aGVuCisgICAgQUNfTVNHX0VSUk9SKFtubyBz
dWl0YWJsZSBsaW5rIGZvcm1hdCBmb3VuZF0pCisgIGZpCisgIFRBUkdFVF9MREZMQUdTPSIk
VEFSR0VUX0xERkxBR1MgLVdsLC1tJGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0Igor
ICBpZiB0ZXN0IHgiJGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0IiA9IHhpMzg2LXBl
OyB0aGVuCisgICAgVEFSR0VUX09CSjJFTEY9Jy4vYnVpbGQtZ3J1Yi1wZTJlbGYnOworICBm
aQorZmkKKworaWYgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0ID0geGkz
ODZfbWFjaG8gfHwgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0ID0geHg4
Nl82NF9tYWNobzsgdGhlbgorICAgVEFSR0VUX0FQUExFX0NDPTEKKyAgIEFDX0NIRUNLX1BS
T0coW1RBUkdFVF9PQkpDT05WXSwgW29iamNvbnZdLCBbb2JqY29udl0sIFtdKQorICAgaWYg
dGVzdCAieCRUQVJHRVRfT0JKQ09OViIgPSB4IDsgdGhlbgorICAgICAgQUNfQ0hFQ0tfUFJP
RyhbVEFSR0VUX09CSkNPTlZdLCBbb2JqY29udl0sIFsuL29iamNvbnZdLCBbXSwgWy5dKQor
ICAgZmkKKyAgIGlmIHRlc3QgIngkVEFSR0VUX09CSkNPTlYiID0geCA7IHRoZW4KKyAgICAg
IEFDX01TR19FUlJPUihbb2JqY29udiBub3QgZm91bmQgd2hpY2ggaXMgcmVxdWlyZWQgd2hl
biBidWlsZGluZyB3aXRoIGFwcGxlIGNvbXBpbGVyXSkKKyAgIGZpCisgICBUQVJHRVRfSU1H
X0xEU0NSSVBUPQorICAgVEFSR0VUX0lNR19DRkxBR1M9Ii1zdGF0aWMiCisgICBUQVJHRVRf
SU1HX0xERkxBR1M9Jy1ub3N0ZGxpYiAtc3RhdGljIC1XbCwtcHJlbG9hZCAtV2wsLXNlZ2Fs
aWduLDIwJworICAgVEFSR0VUX0lNR19MREZMQUdTX0FDPSctbm9zdGRsaWIgLXN0YXRpYyAt
V2wsLXByZWxvYWQgLVdsLC1zZWdhbGlnbiwyMCcKKyAgIFRBUkdFVF9JTUdfQkFTRV9MRE9Q
VD0iLVdsLC1pbWFnZV9iYXNlIgorICAgVEFSR0VUX0xERkxBR1NfT0xETUFHSUM9IiIKK2Vs
aWYgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0ID0geGkzODZwZSAmJiB0
ZXN0IHgkcGxhdGZvcm0gPSB4cGM7IHRoZW4KKyAgVEFSR0VUX0FQUExFX0NDPTAKKyAgVEFS
R0VUX0xERkxBR1NfT0xETUFHSUM9Ii1XbCwtTiIKKyAgVEFSR0VUX0lNR19MRFNDUklQVD0n
JCh0b3Bfc3JjZGlyKSciLyR7Z3J1Yl9jb3JlZGlyfS9jb25mL2kzODYtcGMtY3lnd2luLWlt
Zy1sZC5zYyIKKyAgVEFSR0VUX0lNR19MREZMQUdTPSItV2wsLVQke1RBUkdFVF9JTUdfTERT
Q1JJUFR9IgorICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9Ii1XbCwtVCR7c3JjZGlyfS8ke2dy
dWJfY29yZWRpcn0vY29uZi9pMzg2LXBjLWN5Z3dpbi1pbWctbGQuc2MiCisgIFRBUkdFVF9J
TUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4dCIKKyAgVEFSR0VUX0lNR19DRkxBR1M9CitlbHNl
CisgIFRBUkdFVF9BUFBMRV9DQz0wCisgIFRBUkdFVF9MREZMQUdTX09MRE1BR0lDPSItV2ws
LU4iCisgIFRBUkdFVF9JTUdfTERTQ1JJUFQ9CisgIFRBUkdFVF9JTUdfTERGTEFHUz0nLVds
LC1OJworICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9Jy1XbCwtTicKKyAgVEFSR0VUX0lNR19C
QVNFX0xET1BUPSItV2wsLVR0ZXh0IgorICBUQVJHRVRfSU1HX0NGTEFHUz0KK2ZpCisKK0FD
X1NVQlNUKFRBUkdFVF9MREZMQUdTX09MRE1BR0lDKQorCisKK0xERkxBR1M9IiRUQVJHRVRf
TERGTEFHUyIKIAogaWYgdGVzdCAiJHRhcmdldF9jcHUiID0geDg2XzY0OyB0aGVuCiAgICMg
VXNlIGxhcmdlIG1vZGVsIHRvIHN1cHBvcnQgNEcgbWVtb3J5Cg==
--------------040009090205080801060107--

------enig2OLMRMEPWPNOWEBCSKVXV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ/nJAACgkQmBXlbbo5nOs9mgD7BfHxX9C0fQ010chtKFN8ZUWU
k8tNeSPD5c5cjV9VC4gA/03Jz26kMPztY/+gW9CJqdKU34WCzErCWLGQIv6WA+kO
=XxJD
-----END PGP SIGNATURE-----

------enig2OLMRMEPWPNOWEBCSKVXV--

