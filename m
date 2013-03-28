Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ULMLt-0006Zz-Ib
	for mharc-grub-devel@gnu.org; Thu, 28 Mar 2013 19:35:25 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47661)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <whu@mokafive.com>) id 1ULMLo-0006ZZ-E3
	for grub-devel@gnu.org; Thu, 28 Mar 2013 19:35:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <whu@mokafive.com>) id 1ULMLl-0000mp-F6
	for grub-devel@gnu.org; Thu, 28 Mar 2013 19:35:20 -0400
Received: from mx1.mokafive.com ([38.99.58.15]:59107)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <whu@mokafive.com>) id 1ULMLl-0000mZ-5r
	for grub-devel@gnu.org; Thu, 28 Mar 2013 19:35:17 -0400
Received: from sxnghq01-v.skyblue-technologies.com ([10.83.66.81]) by
	sxnghq01-v ([10.83.66.81]) with mapi; Thu, 28 Mar 2013 16:15:10 -0700
From: Wei Hu <whu@mokafive.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Date: Thu, 28 Mar 2013 16:15:09 -0700
Subject: Grub verify module failed to verify a signed file 
Thread-Topic: Grub verify module failed to verify a signed file 
Thread-Index: AQHOLAlexncwQqpf+Eaucu7HAJrIiw==
Message-ID: <5BA5293F2AE26249A73BD98C735FBBD0043E8F1358@sxnghq01-v>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: multipart/mixed;
	boundary="_005_5BA5293F2AE26249A73BD98C735FBBD0043E8F1358sxnghq01v_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 38.99.58.15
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
X-List-Received-Date: Thu, 28 Mar 2013 23:35:24 -0000

--_005_5BA5293F2AE26249A73BD98C735FBBD0043E8F1358sxnghq01v_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

I am trying to use the grub verify module to verify a detached signature I =
signed using gpg on Linux. I did two different signings. Both of them faile=
d, but at the different places in grub_verify_signature(). I am wonder if I=
 did something wrong or the module has some bugs in it. Let me detail my pr=
ocedure here. The text file, signature file and my public key are all attac=
hed.

Signing Approach 1
-----------------------

On my Ubuntu system, say I want to detached sign myfile.txt

> gpg --detach-sign myfile.txt

It creates the signature file myfile.txt.sig. I noticed it uses ripemd160 h=
ash algorithm. Then I export my public key as

> gpg --output my.pubkey --export 'whu@moka5.com'

The my.pubkey file contains my public key.  Then I create a grub rescue cd =
image with all these three file myfile.txt myfile.txt.sig and my.pubkey.

> grub-mkrescue -o image.iso ./myfile.txt ./myfile.txt.sig ./my.pubkey

After this, I booted the image and at the grub prompt I did

grub > verify_detached /myfile.txt /myfile.txt.sig /my.pubkey

It returns bad signature in grub_verify_signature() after following line:
   ...
    hash->final (context);
    grub_dprintf ("crypt", "alive\n");
    hval =3D hash->read (context);
    if (grub_file_read (sig, hash_start, sizeof (hash_start)) !=3D sizeof (=
hash_start))
         return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad signature"));  =
   =20
    if (grub_memcmp (hval, hash_start, sizeof (hash_start)) !=3D 0)
      return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad signature"));     =
    <-- - failed here

My understanding is it calls ripemd160 algorithm to verify a two byte hash =
value and it failed. So I try to change the algorithm using in gpg for hash=
ing as follows:

Signing Approch 2
---------------------

I just sign the myfile.txt with sha512 like this:

> gpg --digest-algo sha512 --detach-sign myfile.txt

It creates a myfile.txt.sig file. Then a created the iso image and boot jus=
t as in approach 1.

grub > verify_detached /myfile.txt /myfile.txt.sig /my.pubkey

This time I went much further in grub_verify_signature(). It seem failed at=
 last when calling dsa verify routine:

    unsigned nbits =3D gcry_mpi_get_nbits (sk->mpis[1]);
    grub_dprintf ("crypt", "must be %u bits got %d bits\n", nbits,
                  (int)(8 * hash->mdlen));                                 =
                  <---- Here debug output is: must be 17 bits got 512 bits
   ....
    if (!grub_crypto_pk_dsa)
      return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("module `%s' isn't load=
ed"), "gcry_dsa");
    if (grub_crypto_pk_dsa->verify (0, hmpi, mpis, sk->mpis, 0, 0))        =
                         <------ failed here.
      return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad signature"));     =
                     =20

So I guess I was not doing right somewhere? Have you tested this verificati=
on module? The grub_dprintf() output (expecting 17bits but got 512 bits) is=
 very suspicious.

For this Verify module to work, what tool and what procedure should I follo=
w to sign a file?

Thanks so much,

Wei=

--_005_5BA5293F2AE26249A73BD98C735FBBD0043E8F1358sxnghq01v_
Content-Type: text/plain; name="myfile.txt"
Content-Description: myfile.txt
Content-Disposition: attachment; filename="myfile.txt"; size=17;
	creation-date="Thu, 28 Mar 2013 23:11:21 GMT";
	modification-date="Thu, 28 Mar 2013 23:11:21 GMT"
Content-Transfer-Encoding: base64

VGhpcyBpcyBteSBmaWxlLgo=

--_005_5BA5293F2AE26249A73BD98C735FBBD0043E8F1358sxnghq01v_
Content-Type: application/octet-stream; name="myfile.txt.sha512.sig"
Content-Description: myfile.txt.sha512.sig
Content-Disposition: attachment; filename="myfile.txt.sha512.sig"; size=287;
	creation-date="Thu, 28 Mar 2013 23:11:35 GMT";
	modification-date="Thu, 28 Mar 2013 23:11:35 GMT"
Content-Transfer-Encoding: base64

iQEcBAABCgAGBQJRVMrkAAoJEM5FjhpEoLECHd8H/i5DpFHpcyt6SoqeypGCMCmULfzQq/or+r7S
FwN9ADyLOd7idBx3ixMmFhHq+yWP3LV1xE4WFHXGWqUASKYYF738cTKI4iIut/1vki7VvhDuhUkl
H0Hel6LfEKfejXwRh6aYmNn2jXXsc1z0qa4ZzXkm88iaZESYxkeVMVz0HLVs4KKDCAiig3BIQdTw
P/h+W/KxvYKoW7/mldn3POkfehfQvnuOKQyAbwn8KrGLEHcTszFFTzZRi3qmwXWcRdXW/ADEpvRB
YkFCaP1MWG0ZNY0h3Kl+XIWD9KA6gKqBNSHkvuP9wfHizFUIMFCimc6za+NEiCgWfBJbWt/IRndU
5Jo=

--_005_5BA5293F2AE26249A73BD98C735FBBD0043E8F1358sxnghq01v_
Content-Type: application/octet-stream; name="myfile.txt.ripemd160.sig"
Content-Description: myfile.txt.ripemd160.sig
Content-Disposition: attachment; filename="myfile.txt.ripemd160.sig";
	size=287; creation-date="Thu, 28 Mar 2013 23:11:45 GMT";
	modification-date="Thu, 28 Mar 2013 23:11:45 GMT"
Content-Transfer-Encoding: base64

iQEcBAABAgAGBQJRVMsaAAoJEM5FjhpEoLECKokIAMFye4utG4KjKA4yQKOqd9y4JqTmUhDef3Bk
d4waPo+7JbPWam2VVu43AzdrTjHrfGIBPLakMf7ExSJdjnpd1oT1PTWup07ORdPWYChSCERApI90
DyoiJDMhKG2h4HdhRELWELsWdLUU7Tr46QCh9x6BZJvs8NIy24QtS/hLssVWXTYhIVMKYFRKChYR
0V8UJqG0eAyzUCiUJ8CxcpHsKFsOM9SVyYa2LRJd+gmXC28G5qDqXdSsbmTGJOFU2/TUr44S4dMS
Uj3pIUV+YSIKRbZIlkjNq21+v0AT09wExr3+gZ/O8iiu56c1qzpOY1JOzLGxjlE2qPEVtmNNPIs6
mRc=

--_005_5BA5293F2AE26249A73BD98C735FBBD0043E8F1358sxnghq01v_
Content-Type: application/octet-stream; name="my.pubkey"
Content-Description: my.pubkey
Content-Disposition: attachment; filename="my.pubkey"; size=1203;
	creation-date="Thu, 28 Mar 2013 23:11:56 GMT";
	modification-date="Thu, 28 Mar 2013 23:11:56 GMT"
Content-Transfer-Encoding: base64

mQENBFFThAUBCADxmC1qCSZIulqVcI9loOp+jXylpVXB9swvGEGvG7gY0D5Ru4u4NlqGC22DfcqB
mxNxQHmfcCMAq4lmeAV/jiLPUPHtrU+0UXdHZshBAqBBWd0tr+Nbsa5A/vQVrXPP4DnuW60sxcxR
wCYyIDqZEWsrLgnc11O9K27IWFM7Cow3LbI0feBy87kVLhBvf4fOguJ1cGctat3MCBlzaQcBYBf8
TM/F2S04E7vGhcgxrakAjQBs5RCgwF3vNeyXQMZeXz2dbuXDa4TCwzFS1fPO4dpk3UpdVKuHtRC3
0b/oxC6YlWLGHbQP8nKSQe5QlHUQSyjsngm5mz6W7my0vFqYCAD7ABEBAAG0NFdlaSBIdSAobW9r
YWZpdmUgcHJvZHVjdCBzaWduaW5nKSA8d2h1QG1va2FmaXZlLmNvbT6JATgEEwECACIFAlFThAUC
GwMGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAAoJEM5FjhpEoLECc8IIAJadbErL8Mc0nWSRX9Q4
t0cGCGCfA0lb6jfVpCD+MhHJ32AI0hDx5fDp/iAIZN6asVXOPH4VJaOatiw1a3FOqwdv3h9XnKgH
HBItFiCJML4egAfXcftaVEyzS0hh3JYTcoJOItdim1rAPeK4KXHDMQNy1KljORG/ctCAOrNtjMLN
y/SgiNarKCEshIz4YRhbFRrDcbCE3TduLFGl3P3KF5Lb4DyVEFPpC5zNn7hogIC5JgQEUBSiPfpq
fy0P80pBf7GK0m0zTylEg+uThDWAB7p3d9VEILn2++aV2uugOvw9jUMwIM4x76qQDeF0M+9FV3vO
7Yz18l+UK8T1r96pfxy5AQ0EUVOEBQEIAJggOH/G0isc5T/lxaaLCwdNFU0aiNsyD62JCH/4Fbh0
mRuUVE2NppDR9CzJzJv1mMBU6AJWMvstPcm3/TDMSTx/cgjXcjOolfrxxo5zWUvxD3lwN3uABfq2
TUOoSARDyE6EuLIcmgFql12AeY8Kbf3Kuccy16KJxaXWQBjngHQQvYwrkr78fQ3yjDM8ZkjNx9nD
TdaQBmczQTt5cQrs7P9lgxaKnmzrStrb2s8HPdsxulrSP4HvMzM4k/3HL3IDuIWaxYMrrp98QlZP
ayONF9Zjo47N7e+GQcwTWR31dMx1C1HIK/kcvYkZXuoDDQRX4J/iZQZI8kSuBoaHvKqNSIUAEQEA
AYkBHwQYAQIACQUCUVOEBQIbDAAKCRDORY4aRKCxAl32CAC+C9qyhqqVBDVAFJsufjAGPXMVHeY6
TeVTVofgLMNs6ZVcZjT98/LQPkgcL+bG/XUdhNAnUyXSrmDY7FkKSva22+4sBNzlKFmTYH55rm8n
f+80hvhTUYw98ExDzCc7N/lt24bU90qqKxkGz7UXO2vbMZhL1Id1GMyGGSnFBjNzzA+6UusS7G1S
w3CuDONfZwMZODw/VzUj/YWndyTgYoW69vpnS1S2VhaCWvfka4BkiZVMzHBjB+piz7UEdNd2cFon
OFEetsZcCGSfS/7wggghH4m2sZ2bavxl1YCt0NDcJrffEpH2l2bNRkPn+UPsxPo1x9fPIvpwEqMa
7vmBQAZs

--_005_5BA5293F2AE26249A73BD98C735FBBD0043E8F1358sxnghq01v_--

