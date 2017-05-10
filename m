Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8a61-0004fi-Tn
	for mharc-grub-devel@gnu.org; Wed, 10 May 2017 18:28:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49876)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1d8a5z-0004fP-Kg
	for grub-devel@gnu.org; Wed, 10 May 2017 18:28:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1d8a5y-0003Uo-Gh
	for grub-devel@gnu.org; Wed, 10 May 2017 18:28:35 -0400
Received: from mail-yw0-x22e.google.com ([2607:f8b0:4002:c05::22e]:33768)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jonmccune@google.com>)
	id 1d8a5y-0003Ub-8x
	for grub-devel@gnu.org; Wed, 10 May 2017 18:28:34 -0400
Received: by mail-yw0-x22e.google.com with SMTP id 203so4892877ywe.0
	for <grub-devel@gnu.org>; Wed, 10 May 2017 15:28:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=WZWQrYKPYxDxbFtOblrZci4sK6tb6X8VI7R8f3vC3yg=;
	b=KD8rXkFQXPvhuXtHSMN12VfKhFS8UrQv2S7TCo4crxVYvZUaag2aU85A+vOf9vGTJv
	ri6RbugY24icV7IK9JBe6Ch6XL2SzhrApcfvNSJUxpPzEuh/uH5rSOdccIV9CCCXLZSj
	9n3+8Lnbjhxz4K35hLcCA3j+ABqP9Ago25PoC2Fj6YPjh1dzStxpLNdAJ77GnhKjpiNI
	DLJ4io6xmMx//BUL3DRBU0OnAn5uI6RZAwrMlfxztqsmOnvbcLcgD2RbEbOElTl3DkIg
	rknadMj8gnoaLN7WbtwbYRvjWr6Osmop9Ylm5BSI8AkGHokWUyVZSmY9pzd8XDXrg83L
	Ty7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=WZWQrYKPYxDxbFtOblrZci4sK6tb6X8VI7R8f3vC3yg=;
	b=LBR9CoBqNTLOgperejmza5gTpTzlt4t3nV3OO7hSECDOtORM4L+0S3fCOPxa9Ayanq
	k35mZXrjPuSCZPeA5VdeWGd/GjKtJ3sKbh1CcuJIMyvFdMQnsrtmGBEyBaq4sXpMTZhi
	O+6PXOe1AU6WJ0rFTZEI5pJ68QOzc0gx7MnkcRxLhBIjxJ09Xkm8erqUwY/vCdPuysT8
	BbOrK3h2xsbA+Ogo/gvsvPnBAlMggCkQ4ozKfHcDqkc/QxQXX72uvgV2WhPFQ1J0OPUw
	IQvGD01DRBwypnrjcrlcdEoku4pHHA5NrCd+F5XbfcDrhoW3ushvukaoZ9cR0vt+9kEk
	Gshg==
X-Gm-Message-State: AODbwcAlXeV7AjGmqrUTqaKfekunH7nq2/VzbT5YIiXq/Zyl886EwNmr
	2Wr1Sozdtp0FByqOXyqaGFcRU0jk25VeRF6Ckg==
X-Received: by 10.129.160.197 with SMTP id x188mr7221210ywg.98.1494455312892; 
	Wed, 10 May 2017 15:28:32 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.37.202.194 with HTTP; Wed, 10 May 2017 15:28:32 -0700 (PDT)
In-Reply-To: <CAEaD8JNTGfss9XryvFA81oPEPT8pSUk98stKnywnPsJoE2NTHg@mail.gmail.com>
References: <trinity-7abc752f-131c-4917-a665-834ba7258f49-1481058219089@3capp-mailcom-bs08>
	<cfc4a409-00e1-c756-9b71-ac6a1265b94b@gmail.com>
	<CAEaD8JNTGfss9XryvFA81oPEPT8pSUk98stKnywnPsJoE2NTHg@mail.gmail.com>
From: Jon McCune <jonmccune@google.com>
Date: Wed, 10 May 2017 15:28:32 -0700
Message-ID: <CADtfRCXp56Ds_Y=Oab-J1Ovb0x0dtpQWiiyRt1gn6+mLedjJEA@mail.gmail.com>
Subject: Re: edif / create files from a grub module
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
	micalg=sha-256; boundary="94eb2c085912158c86054f32fe3c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22e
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
X-List-Received-Date: Wed, 10 May 2017 22:28:37 -0000

--94eb2c085912158c86054f32fe3c
Content-Type: multipart/alternative; boundary=94eb2c0859120f383e054f32fe97

--94eb2c0859120f383e054f32fe97
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Jean-Francois,

It's possible to write one's grub.cfg to save GRUB environment variables in
pre-existing GRUB environment variable files on an ext4 filesystem. What
types of sanity-checking are you looking to do? It may be possible to
achieve what you want with just these mechanisms.

-Jon


On Wed, May 10, 2017 at 3:13 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> On Sat, Dec 10, 2016, 18:29 Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
>> 07.12.2016 00:03, Jean-Francois Le Breton =D0=BF=D0=B8=D1=88=D0=B5=D1=82=
:
>> > Hello,
>> >      I would like to add some checks and modifications to the Linux
>> command line
>> > before booting the OS.
>> >      So I am considering writing a grub module which will modify some
>> grub.cfg
>> > parameters according to data retreived somewhere on dedicated hardware=
.
>> >       I just realized that it was not possible to write files (on EFI
>> partition
>> > or EXT4 partition).
>> >       Is there an available patch to allow file modifications ?
>> >       I am using grubx64.efi + my module.
>>
>> There is no write support in GRUB nor am I aware of any plans to add
>> one.
>
> This is not just lack of plans. Writing to FS structures is inherently
> dangerous abd may result in FS corruption. So for safety reasons we rejec=
t
> writes to FS except in very controlled ways.
>
>> The only limited possibility is overwriting of existing file using
>> blocklists as long as it resides on plain device (no RAID/volume
>> manager/crypto/etc).
>
>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--94eb2c0859120f383e054f32fe97
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Jean-Francois,<br></div><div><br></div>It&#39;s possi=
ble to write one&#39;s grub.cfg to save GRUB environment variables in pre-e=
xisting GRUB environment variable files on an ext4 filesystem. What types o=
f sanity-checking are you looking to do? It may be possible to achieve what=
 you want with just these mechanisms.<div><br></div><div>-Jon</div><div><br=
></div></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On W=
ed, May 10, 2017 at 3:13 PM, Vladimir &#39;phcoder&#39; Serbinenko <span di=
r=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcode=
r@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span c=
lass=3D""><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, Dec 1=
0, 2016, 18:29 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com" =
target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">07.12.2016 00:03, Jean-Francois Le Breton =D0=BF=D0=B8=D1=
=88=D0=B5=D1=82:<br>
&gt; Hello,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 I would like to add some checks and modifications =
to the Linux command line<br>
&gt; before booting the OS.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 So I am considering writing a grub module which wi=
ll modify some grub.cfg<br>
&gt; parameters according to data retreived somewhere on dedicated hardware=
.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0I just realized that it was not possible to =
write files (on EFI partition<br>
&gt; or EXT4 partition).<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0Is there an available patch to allow file mo=
difications ?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0I am using grubx64.efi + my module.<br>
<br>
There is no write support in GRUB nor am I aware of any plans to add<br>
one.</blockquote></div></span><div>This is not just lack of plans. Writing =
to FS structures is inherently dangerous abd may result in FS corruption. S=
o for safety reasons we reject writes to FS except in very controlled ways.=
</div><div class=3D"HOEnZb"><div class=3D"h5"><div class=3D"gmail_quote"><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex"> The only limited possibility is overwriting o=
f existing file using<br>
blocklists as long as it resides on plain device (no RAID/volume<br>
manager/crypto/etc).</blockquote></div><div class=3D"gmail_quote"><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">
<br>
<br>
<br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</blockquote></div>
</div></div><br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>

--94eb2c0859120f383e054f32fe97--

--94eb2c085912158c86054f32fe3c
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIS7QYJKoZIhvcNAQcCoIIS3jCCEtoCAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghBTMIIEXDCCA0SgAwIBAgIOSBtqDm4P/739RPqw/wcwDQYJKoZIhvcNAQELBQAwZDELMAkGA1UE
BhMCQkUxGTAXBgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExOjA4BgNVBAMTMUdsb2JhbFNpZ24gUGVy
c29uYWxTaWduIFBhcnRuZXJzIENBIC0gU0hBMjU2IC0gRzIwHhcNMTYwNjE1MDAwMDAwWhcNMjEw
NjE1MDAwMDAwWjBMMQswCQYDVQQGEwJCRTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEiMCAG
A1UEAxMZR2xvYmFsU2lnbiBIViBTL01JTUUgQ0EgMTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCC
AQoCggEBALR23lKtjlZW/17kthzYcMHHKFgywfc4vLIjfq42NmMWbXkNUabIgS8KX4PnIFsTlD6F
GO2fqnsTygvYPFBSMX4OCFtJXoikP2CQlEvO7WooyE94tqmqD+w0YtyP2IB5j4KvOIeNv1Gbnnes
BIUWLFxs1ERvYDhmk+OrvW7Vd8ZfpRJj71Rb+QQsUpkyTySaqALXnyztTDp1L5d1bABJN/bJbEU3
Hf5FLrANmognIu+Npty6GrA6p3yKELzTsilOFmYNWg7L838NS2JbFOndl+ce89gM36CW7vyhszi6
6LqqzJL8MsmkP53GGhf11YMP9EkmawYouMDP/PwQYhIiUO0CAwEAAaOCASIwggEeMA4GA1UdDwEB
/wQEAwIBBjAdBgNVHSUEFjAUBggrBgEFBQcDAgYIKwYBBQUHAwQwEgYDVR0TAQH/BAgwBgEB/wIB
ADAdBgNVHQ4EFgQUyzgSsMeZwHiSjLMhleb0JmLA4D8wHwYDVR0jBBgwFoAUJiSSix/TRK+xsBtt
r+500ox4AAMwSwYDVR0fBEQwQjBAoD6gPIY6aHR0cDovL2NybC5nbG9iYWxzaWduLmNvbS9ncy9n
c3BlcnNvbmFsc2lnbnB0bnJzc2hhMmcyLmNybDBMBgNVHSAERTBDMEEGCSsGAQQBoDIBKDA0MDIG
CCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzANBgkqhkiG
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
QAYIKwYBBQUHMAKGNGh0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5jb20vY2FjZXJ0L2dzaHZzbWlt
ZWNhMS5jcnQwHQYDVR0OBBYEFGbZ8QmteZ5hispMk+9r4MrTQhYaMB8GA1UdIwQYMBaAFMs4ErDH
mcB4koyzIZXm9CZiwOA/MEwGA1UdIARFMEMwQQYJKwYBBAGgMgEoMDQwMgYIKwYBBQUHAgEWJmh0
dHBzOi8vd3d3Lmdsb2JhbHNpZ24uY29tL3JlcG9zaXRvcnkvMDsGA1UdHwQ0MDIwMKAuoCyGKmh0
dHA6Ly9jcmwuZ2xvYmFsc2lnbi5jb20vZ3NodnNtaW1lY2ExLmNybDAOBgNVHQ8BAf8EBAMCBaAw
HQYDVR0lBBYwFAYIKwYBBQUHAwIGCCsGAQUFBwMEMA0GCSqGSIb3DQEBCwUAA4IBAQBOzWdaIDLr
0CKGF5nZLWSt3f+uqrW8pMFKgQdB5aECrz6WXtPYlW/G0/C7hcjgTIWG8GdAr9112h5fW4lbr5+q
ElE3XYL46bQhxQW5Nyqe3DW7Do9Isw+5QyPywt0RNgZKGA/PY0PyrV4q2U4AGf3fG+QFYvtU3jd6
eGkMxCFgQX+Tj96vqksgL/ikoJh1+juLFCRC+Z5wjC7lZlbWEyg521bo/nRca3eaUwTlIopIcS+c
FvQqNgjQXw03/QlZbtZ5rsr3FPxePD8kCPswIEEsl9vuB039RanUCFn0ESfRiqekykYOoAubHs/s
TFjyKLcXyMVnsEDp415Cz4DZRi/pMYICXjCCAloCAQEwXDBMMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEiMCAGA1UEAxMZR2xvYmFsU2lnbiBIViBTL01JTUUgQ0EgMQIM
cTz00aJSwzoBIbVFMA0GCWCGSAFlAwQCAQUAoIHUMC8GCSqGSIb3DQEJBDEiBCDvAf4Jvv3cq/2e
wUBSDHQOjobJLQX6wJQ9yfjk1SlW+zAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3
DQEJBTEPFw0xNzA1MTAyMjI4MzNaMGkGCSqGSIb3DQEJDzFcMFowCwYJYIZIAWUDBAEqMAsGCWCG
SAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEKMAsGCSqGSIb3DQEB
BzALBglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAlsQJ5Ts+QqKqHUMgQ724SZ8J5SPdVb/l
3qHg8R/wE4xbh+BNg90Nb8vXhGm45qI5Yp2z/wG9zuHIO3PfT0MUbPDfOIoVuzih7IQU9yq0AyuQ
d0X7tkGyOwUPM0QTn1qZndltVoVgrBZhWG9mZ0UBBOSX9gsriKkF/chT4amwV43GZJlGzZGMcne1
fFe0uhCCR3KI0rP6rneMOtN/NG31oY7BiGu1qrIOH68E9Ge1vc+T9LVXBBgKj2x+L+Z1dPSWb/yo
GwgStw3uuzmwjH653a9iLv0Cc7qOf/WFu4s42iAKpghgsiae06xLm6PH9Wj2akjJYjU8w/lB2QnB
W/IwfQ==
--94eb2c085912158c86054f32fe3c--

