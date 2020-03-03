Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j95ZL-0002Fp-LE
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 06:18:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36966)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1j95ZI-0002Co-DV
 for grub-devel@gnu.org; Tue, 03 Mar 2020 06:18:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1j95ZG-0007Zj-FL
 for grub-devel@gnu.org; Tue, 03 Mar 2020 06:18:32 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11]:36363 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1j95ZG-0007Xl-3Y
 for grub-devel@gnu.org; Tue, 03 Mar 2020 06:18:30 -0500
Received: from hypnotoad.molgen.mpg.de (hypnotoad.molgen.mpg.de [141.14.18.16])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 0576320644692;
 Tue,  3 Mar 2020 12:18:19 +0100 (CET)
Subject: Re: master fails to create moddep.lst, related to luks2 changes
To: Olaf Hering <olaf@aepfle.de>
References: <20200303094824.297e6f84.olaf@aepfle.de>
Cc: grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <85a85a78-0d54-0c4c-b93f-cc56c7658eb9@molgen.mpg.de>
Date: Tue, 3 Mar 2020 12:18:18 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200303094824.297e6f84.olaf@aepfle.de>
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
 micalg=sha-256; boundary="------------ms090603000300020704030202"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Mar 2020 11:18:34 -0000

This is a cryptographically signed message in MIME format.

--------------ms090603000300020704030202
Content-Type: text/plain; charset=windows-1252
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

Dear Olaf,


On 2020-03-03 09:48, Olaf Hering wrote:
> After upgrade from 4e75b2ae313b13b5bfb54cc5e5c53368d6eb2a08..d5a32255de=
0e073881980fca0262000c865b30dd I get this compile error:
>=20
> env CFLAGS=3D-Wall CXXFLAGS=3D-Wall FFLAGS=3D-Wall ../grub2-src/configu=
re --target=3Di386-suse-linux --with-platform=3Dpc --prefix=3D/usr/lib64/=
grub2-chainloader --disable-boot-time --disable-cache-stats --disable-dev=
ice-mapper --disable-efiemu --disable-grub-emu-pci --disable-grub-emu-sdl=
 --disable-grub-mkfont --disable-grub-mount --disable-grub-themes --disab=
le-liblzma --disable-libzfs --disable-mm-debug --disable-nls --disable-we=
rror --enable-rpath --with-bootdir=3D/chainloader/grub2-chainloader --ena=
ble-grub-mkfont --enable-grub-themes --with-grubdir=3Dgrub2

Please share the commands, how you configured your system?

    $ ./bootstrap
    $ ./configure

That builds fine in my environment.

> ...
> [  187s] cat kernel_syms.lst > syminfo.lst.new
> [  187s] for m in disk.module trig.module cs5536.module        usb.modu=
le         usbserial_common.module         usbserial_pl2303.module       =
  usbserial_ftdi.module         usbserial_usbdebug.module         uhci.mo=
dule        ohci.module        ehci.module         pci.module    nativedi=
sk.module             cmostest.module         cmosdump.module         ior=
w.module       cbtable.module      cbtime.module       cbls.module       =
cbmemc.module       regexp.module acpi.module          lsacpi.module     =
                                        blocklist.module  boot.module    =
             cat.module cmp.module configfile.module cpuid.module        =
  date.module drivemap.module echo.module eval.module extcmd.module      =
        gptsync.module  halt.module                       reboot.module  =
                    hashsum.module pgp.module verifiers.module  hdparm.mo=
dule         help.module hexdump.module keystatus.module   loadenv.module=
 ls.module lsmmap.module lspci.module        memrw.module minicmd.module =
parttool.module password.module password_pbkdf2.module play.module       =
spkmodem.module       morse.module       probe.module read.module search.=
module search_fs_file.module search_fs_uuid.module search_label.module se=
tpci.module        pcidump.module        sleep.module smbios.module      =
      terminal.module test.module true.module usbtest.module         vide=
oinfo.module videotest.module xnu_uuid.module dm_nv.module loopback.modul=
e cryptodisk.module json.module afsplitter.module luks.module luks2.modul=
e geli.module lvm.module ldm.module mdraid09.module mdraid09_be.module md=
raid1x.module diskfilter.module raid5rec.module raid6rec.module scsi.modu=
le memdisk.module ata.module         ahci.module        pata.module      =
   biosdisk.module usbms.module          efiemu.module      font.module  =
                 procfs.module affs.module afs.module bfs.module zstd.mod=
ule btrfs.module archelp.module cbfs.module cpio.module cpio_be.module ne=
wc.module odc.module ext2.module fat.module exfat.module f2fs.module fshe=
lp.module hfs.module hfsplus.module hfspluscomp.module iso9660.module jfs=
=2Emodule minix.module minix2.module minix3.module minix_be.module minix2=
_be.module minix3_be.module nilfs2.module ntfs.module ntfscomp.module rei=
serfs.module romfs.module sfs.module squash4.module tar.module udf.module=
 ufs1.module ufs1_be.module ufs2.module xfs.module zfs.module zfscrypt.mo=
dule zfsinfo.module macbless.module pxe.module gettext.module gfxmenu.mod=
ule hello.module gzio.module offsetio.module  bufio.module               =
    elf.module crypto.module pbkdf2.module relocator.module              =
datetime.module                      setjmp.module aout.module       bsd.=
module       plan9.module linux16.module       ntldr.module truecrypt.mod=
ule freedos.module pxechain.module multiboot2.module           multiboot.=
module         linux.module                           xnu.module     rand=
om.module     macho.module   chain.module         mmap.module            =
    normal.module part_acorn.module part_amiga.module part_apple.module p=
art_gpt.module part_msdos.module part_sun.module part_plan.module part_dv=
h.module part_bsd.module part_sunpc.module part_dfly.module msdospart.mod=
ule at_keyboard.module        gfxterm.module                   gfxterm_ba=
ckground.module serial.module                sendkey.module terminfo.modu=
le            usb_keyboard.module         vga.module vga_text.module mda_=
text.module    video_cirrus.module       video_bochs.module       functio=
nal_test.module exfctest.module strtoull_test.module setjmp_test.module s=
ignature_test.module sleep_test.module xnu_uuid_test.module pbkdf2_test.m=
odule  legacy_password_test.module       div.module                 div_t=
est.module mul_test.module shift_test.module cmp_test.module ctz_test.mod=
ule bswap_test.module videotest_checksum.module gfxterm_menu.module cmdli=
ne_cat_test.module bitmap.module bitmap_scale.module          jpeg.module=
 png.module tga.module vbe.module  video_fb.module                    vid=
eo.module                   video_colors.module   datehook.module net.mod=
ule tftp.module http.module             legacycfg.module      syslinuxcfg=
=2Emodule test_blockarg.module xzio.module lzopio.module testload.module =
backtrace.module          lsapm.module keylayouts.module       priority_q=
ueue.module time.module   adler32.module crc64.module mpi.module all_vide=
o.module gdb.module      testspeed.module  tr.module progress.module file=
=2Emodule rdmsr.module       wrmsr.module       gcry_arcfour.module gcry_=
blowfish.module gcry_camellia.module gcry_cast5.module gcry_crc.module gc=
ry_des.module gcry_dsa.module gcry_idea.module gcry_md4.module gcry_md5.m=
odule gcry_rfc2268.module gcry_rijndael.module gcry_rmd160.module gcry_rs=
a.module gcry_seed.module gcry_serpent.module gcry_sha1.module gcry_sha25=
6.module gcry_sha512.module gcry_tiger.module gcry_twofish.module gcry_wh=
irlpool.module; do \
> [  187s]   sh gensyminfo.sh $m >> syminfo.lst.new || exit 1; \
> [  187s] done
> [  188s] mv syminfo.lst.new syminfo.lst
> [  188s] cat syminfo.lst | sort | gawk -f ../../grub2-src/grub-core/gen=
moddep.awk > moddep.lst || (rm -f moddep.lst; exit 1)
> [  188s] grub_debug_free in luks2 is not defined
> [  188s] grub_debug_malloc in luks2 is not defined
> [  188s] make[3]: *** [Makefile:47208: moddep.lst] Error 1
> [  188s] make[3]: Leaving directory '/home/abuild/rpmbuild/BUILD/grub2-=
20200228T124129.d5a32255d/builddir-i386-pc/grub-core'
>=20
> Any idea what needs to be done to fix this?
Please bisect the problem to found out the commit introducing the
build regression in your environment.


Kind regards,

Paul


--------------ms090603000300020704030202
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIAGCSqGSIb3DQEHAqCAMIACAQExDzANBglghkgBZQMEAgEFADCABgkqhkiG9w0BBwEAAKCC
EFowggUSMIID+qADAgECAgkA4wvV+K8l2YEwDQYJKoZIhvcNAQELBQAwgYIxCzAJBgNVBAYT
AkRFMSswKQYDVQQKDCJULVN5c3RlbXMgRW50ZXJwcmlzZSBTZXJ2aWNlcyBHbWJIMR8wHQYD
VQQLDBZULVN5c3RlbXMgVHJ1c3QgQ2VudGVyMSUwIwYDVQQDDBxULVRlbGVTZWMgR2xvYmFs
Um9vdCBDbGFzcyAyMB4XDTE2MDIyMjEzMzgyMloXDTMxMDIyMjIzNTk1OVowgZUxCzAJBgNV
BAYTAkRFMUUwQwYDVQQKEzxWZXJlaW4genVyIEZvZXJkZXJ1bmcgZWluZXMgRGV1dHNjaGVu
IEZvcnNjaHVuZ3NuZXR6ZXMgZS4gVi4xEDAOBgNVBAsTB0RGTi1QS0kxLTArBgNVBAMTJERG
Ti1WZXJlaW4gQ2VydGlmaWNhdGlvbiBBdXRob3JpdHkgMjCCASIwDQYJKoZIhvcNAQEBBQAD
ggEPADCCAQoCggEBAMtg1/9moUHN0vqHl4pzq5lN6mc5WqFggEcVToyVsuXPztNXS43O+FZs
FVV2B+pG/cgDRWM+cNSrVICxI5y+NyipCf8FXRgPxJiZN7Mg9mZ4F4fCnQ7MSjLnFp2uDo0p
eQcAIFTcFV9Kltd4tjTTwXS1nem/wHdN6r1ZB+BaL2w8pQDcNb1lDY9/Mm3yWmpLYgHurDg0
WUU2SQXaeMpqbVvAgWsRzNI8qIv4cRrKO+KA3Ra0Z3qLNupOkSk9s1FcragMvp0049ENF4N1
xDkesJQLEvHVaY4l9Lg9K7/AjsMeO6W/VRCrKq4Xl14zzsjz9AkH4wKGMUZrAcUQDBHHWekC
AwEAAaOCAXQwggFwMA4GA1UdDwEB/wQEAwIBBjAdBgNVHQ4EFgQUk+PYMiba1fFKpZFK4OpL
4qIMz+EwHwYDVR0jBBgwFoAUv1kgNgB5oKAia4zV8mHSuCzLgkowEgYDVR0TAQH/BAgwBgEB
/wIBAjAzBgNVHSAELDAqMA8GDSsGAQQBga0hgiwBAQQwDQYLKwYBBAGBrSGCLB4wCAYGZ4EM
AQICMEwGA1UdHwRFMEMwQaA/oD2GO2h0dHA6Ly9wa2kwMzM2LnRlbGVzZWMuZGUvcmwvVGVs
ZVNlY19HbG9iYWxSb290X0NsYXNzXzIuY3JsMIGGBggrBgEFBQcBAQR6MHgwLAYIKwYBBQUH
MAGGIGh0dHA6Ly9vY3NwMDMzNi50ZWxlc2VjLmRlL29jc3ByMEgGCCsGAQUFBzAChjxodHRw
Oi8vcGtpMDMzNi50ZWxlc2VjLmRlL2NydC9UZWxlU2VjX0dsb2JhbFJvb3RfQ2xhc3NfMi5j
ZXIwDQYJKoZIhvcNAQELBQADggEBAIcL/z4Cm2XIVi3WO5qYi3FP2ropqiH5Ri71sqQPrhE4
eTizDnS6dl2e6BiClmLbTDPo3flq3zK9LExHYFV/53RrtCyD2HlrtrdNUAtmB7Xts5et6u5/
MOaZ/SLick0+hFvu+c+Z6n/XUjkurJgARH5pO7917tALOxrN5fcPImxHhPalR6D90Bo0fa3S
PXez7vTXTf/D6OWST1k+kEcQSrCFWMBvf/iu7QhCnh7U3xQuTY+8npTD5+32GPg8SecmqKc2
2CzeIs2LgtjZeOJVEqM7h0S2EQvVDFKvaYwPBt/QolOLV5h7z/0HJPT8vcP9SpIClxvyt7bP
ZYoaorVyGTkwggWNMIIEdaADAgECAgwcOtRQhH7u81j4jncwDQYJKoZIhvcNAQELBQAwgZUx
CzAJBgNVBAYTAkRFMUUwQwYDVQQKEzxWZXJlaW4genVyIEZvZXJkZXJ1bmcgZWluZXMgRGV1
dHNjaGVuIEZvcnNjaHVuZ3NuZXR6ZXMgZS4gVi4xEDAOBgNVBAsTB0RGTi1QS0kxLTArBgNV
BAMTJERGTi1WZXJlaW4gQ2VydGlmaWNhdGlvbiBBdXRob3JpdHkgMjAeFw0xNjExMDMxNTI0
NDhaFw0zMTAyMjIyMzU5NTlaMGoxCzAJBgNVBAYTAkRFMQ8wDQYDVQQIDAZCYXllcm4xETAP
BgNVBAcMCE11ZW5jaGVuMSAwHgYDVQQKDBdNYXgtUGxhbmNrLUdlc2VsbHNjaGFmdDEVMBMG
A1UEAwwMTVBHIENBIC0gRzAyMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAnhx4
59Lh4WqgOs/Md04XxU2yFtfM15ZuJV0PZP7BmqSJKLLPyqmOrADfNdJ5PIGBto2JBhtRRBHd
G0GROOvTRHjzOga95WOTeura79T21FWwwAwa29OFnD3ZplQs6HgdwQrZWNi1WHNJxn/4mA19
rNEBUc5urSIpZPvZi5XmlF3v3JHOlx3KWV7mUteB4pwEEfGTg4npPAJbp2o7arxQdoIq+Pu2
OsvqhD7Rk4QeaX+EM1QS4lqd1otW4hE70h/ODPy1xffgbZiuotWQLC6nIwa65Qv6byqlIX0q
Zuu99Vsu+r3sWYsL5SBkgecNI7fMJ5tfHrjoxfrKl/ErTAt8GQIDAQABo4ICBTCCAgEwEgYD
VR0TAQH/BAgwBgEB/wIBATAOBgNVHQ8BAf8EBAMCAQYwKQYDVR0gBCIwIDANBgsrBgEEAYGt
IYIsHjAPBg0rBgEEAYGtIYIsAQEEMB0GA1UdDgQWBBTEiKUH7rh7qgwTv9opdGNSG0lwFjAf
BgNVHSMEGDAWgBST49gyJtrV8UqlkUrg6kviogzP4TCBjwYDVR0fBIGHMIGEMECgPqA8hjpo
dHRwOi8vY2RwMS5wY2EuZGZuLmRlL2dsb2JhbC1yb290LWcyLWNhL3B1Yi9jcmwvY2Fjcmwu
Y3JsMECgPqA8hjpodHRwOi8vY2RwMi5wY2EuZGZuLmRlL2dsb2JhbC1yb290LWcyLWNhL3B1
Yi9jcmwvY2FjcmwuY3JsMIHdBggrBgEFBQcBAQSB0DCBzTAzBggrBgEFBQcwAYYnaHR0cDov
L29jc3AucGNhLmRmbi5kZS9PQ1NQLVNlcnZlci9PQ1NQMEoGCCsGAQUFBzAChj5odHRwOi8v
Y2RwMS5wY2EuZGZuLmRlL2dsb2JhbC1yb290LWcyLWNhL3B1Yi9jYWNlcnQvY2FjZXJ0LmNy
dDBKBggrBgEFBQcwAoY+aHR0cDovL2NkcDIucGNhLmRmbi5kZS9nbG9iYWwtcm9vdC1nMi1j
YS9wdWIvY2FjZXJ0L2NhY2VydC5jcnQwDQYJKoZIhvcNAQELBQADggEBABLpeD5FygzqOjj+
/lAOy20UQOGWlx0RMuPcI4nuyFT8SGmK9lD7QCg/HoaJlfU/r78ex+SEide326evlFAoJXIF
jVyzNltDhpMKrPIDuh2N12zyn1EtagqPL6hu4pVRzcBpl/F2HCvtmMx5K4WN1L1fmHWLcSap
dhXLvAZ9RG/B3rqyULLSNN8xHXYXpmtvG0VGJAndZ+lj+BH7uvd3nHWnXEHC2q7iQlDUqg0a
wIqWJgdLlx1Q8Dg/sodv0m+LN0kOzGvVDRCmowBdWGhhusD+duKV66pBl+qhC+4LipariWaM
qK5ppMQROATjYeNRvwI+nDcEXr2vDaKmdbxgDVwwggWvMIIEl6ADAgECAgweKlJIhfynPMVG
/KIwDQYJKoZIhvcNAQELBQAwajELMAkGA1UEBhMCREUxDzANBgNVBAgMBkJheWVybjERMA8G
A1UEBwwITXVlbmNoZW4xIDAeBgNVBAoMF01heC1QbGFuY2stR2VzZWxsc2NoYWZ0MRUwEwYD
VQQDDAxNUEcgQ0EgLSBHMDIwHhcNMTcxMTE0MTEzNDE2WhcNMjAxMTEzMTEzNDE2WjCBizEL
MAkGA1UEBhMCREUxIDAeBgNVBAoMF01heC1QbGFuY2stR2VzZWxsc2NoYWZ0MTQwMgYDVQQL
DCtNYXgtUGxhbmNrLUluc3RpdHV0IGZ1ZXIgbW9sZWt1bGFyZSBHZW5ldGlrMQ4wDAYDVQQL
DAVNUElNRzEUMBIGA1UEAwwLUGF1bCBNZW56ZWwwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAw
ggEKAoIBAQDIh/UR/AX/YQ48VWWDMLTYtXjYJyhRHMc81ZHMMoaoG66lWB9MtKRTnB5lovLZ
enTIUyPsCrMhTqV9CWzDf6v9gOTWVxHEYqrUwK5H1gx4XoK81nfV8oGV4EKuVmmikTXiztGz
peyDmOY8o/EFNWP7YuRkY/lPQJQBeBHYq9AYIgX4StuXu83nusq4MDydygVOeZC15ts0tv3/
6WmibmZd1OZRqxDOkoBbY3Djx6lERohs3IKS6RKiI7e90rCSy9rtidJBOvaQS9wvtOSKPx0a
+2pAgJEVzZFjOAfBcXydXtqXhcpOi2VCyl+7+LnnTz016JJLsCBuWEcB3kP9nJYNAgMBAAGj
ggIxMIICLTAJBgNVHRMEAjAAMA4GA1UdDwEB/wQEAwIF4DAdBgNVHSUEFjAUBggrBgEFBQcD
AgYIKwYBBQUHAwQwHQYDVR0OBBYEFHM0Mc3XjMLlhWpp4JufRELL4A/qMB8GA1UdIwQYMBaA
FMSIpQfuuHuqDBO/2il0Y1IbSXAWMCAGA1UdEQQZMBeBFXBtZW56ZWxAbW9sZ2VuLm1wZy5k
ZTB9BgNVHR8EdjB0MDigNqA0hjJodHRwOi8vY2RwMS5wY2EuZGZuLmRlL21wZy1nMi1jYS9w
dWIvY3JsL2NhY3JsLmNybDA4oDagNIYyaHR0cDovL2NkcDIucGNhLmRmbi5kZS9tcGctZzIt
Y2EvcHViL2NybC9jYWNybC5jcmwwgc0GCCsGAQUFBwEBBIHAMIG9MDMGCCsGAQUFBzABhido
dHRwOi8vb2NzcC5wY2EuZGZuLmRlL09DU1AtU2VydmVyL09DU1AwQgYIKwYBBQUHMAKGNmh0
dHA6Ly9jZHAxLnBjYS5kZm4uZGUvbXBnLWcyLWNhL3B1Yi9jYWNlcnQvY2FjZXJ0LmNydDBC
BggrBgEFBQcwAoY2aHR0cDovL2NkcDIucGNhLmRmbi5kZS9tcGctZzItY2EvcHViL2NhY2Vy
dC9jYWNlcnQuY3J0MEAGA1UdIAQ5MDcwDwYNKwYBBAGBrSGCLAEBBDARBg8rBgEEAYGtIYIs
AQEEAwYwEQYPKwYBBAGBrSGCLAIBBAMGMA0GCSqGSIb3DQEBCwUAA4IBAQCQs6bUDROpFO2F
Qz2FMgrdb39VEo8P3DhmpqkaIMC5ZurGbbAL/tAR6lpe4af682nEOJ7VW86ilsIJgm1j0ueY
aOuL8jrN4X7IF/8KdZnnNnImW3QVni6TCcc+7+ggci9JHtt0IDCj5vPJBpP/dKXLCN4M+exl
GXYpfHgxh8gclJPY1rquhQrihCzHfKB01w9h9tWZDVMtSoy9EUJFhCXw7mYUsvBeJwZesN2B
fndPkrXx6XWDdU3S1LyKgHlLIFtarLFm2Hb5zAUR33h+26cN6ohcGqGEEzgIG8tXS8gztEaj
1s2RyzmKd4SXTkKR3GhkZNVWy+gM68J7jP6zzN+cMYIDmjCCA5YCAQEwejBqMQswCQYDVQQG
EwJERTEPMA0GA1UECAwGQmF5ZXJuMREwDwYDVQQHDAhNdWVuY2hlbjEgMB4GA1UECgwXTWF4
LVBsYW5jay1HZXNlbGxzY2hhZnQxFTATBgNVBAMMDE1QRyBDQSAtIEcwMgIMHipSSIX8pzzF
RvyiMA0GCWCGSAFlAwQCAQUAoIIB8TAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqG
SIb3DQEJBTEPFw0yMDAzMDMxMTE4MThaMC8GCSqGSIb3DQEJBDEiBCAAsi2Gw2cMQchUmgbH
Lj3EhSDnvkn+BhYw2tmlI0SaODBsBgkqhkiG9w0BCQ8xXzBdMAsGCWCGSAFlAwQBKjALBglg
hkgBZQMEAQIwCgYIKoZIhvcNAwcwDgYIKoZIhvcNAwICAgCAMA0GCCqGSIb3DQMCAgFAMAcG
BSsOAwIHMA0GCCqGSIb3DQMCAgEoMIGJBgkrBgEEAYI3EAQxfDB6MGoxCzAJBgNVBAYTAkRF
MQ8wDQYDVQQIDAZCYXllcm4xETAPBgNVBAcMCE11ZW5jaGVuMSAwHgYDVQQKDBdNYXgtUGxh
bmNrLUdlc2VsbHNjaGFmdDEVMBMGA1UEAwwMTVBHIENBIC0gRzAyAgweKlJIhfynPMVG/KIw
gYsGCyqGSIb3DQEJEAILMXygejBqMQswCQYDVQQGEwJERTEPMA0GA1UECAwGQmF5ZXJuMREw
DwYDVQQHDAhNdWVuY2hlbjEgMB4GA1UECgwXTWF4LVBsYW5jay1HZXNlbGxzY2hhZnQxFTAT
BgNVBAMMDE1QRyBDQSAtIEcwMgIMHipSSIX8pzzFRvyiMA0GCSqGSIb3DQEBAQUABIIBAE/R
4MEeOI9wLXE2hfY2cSqt8wGCxHLA3P+aMchkN3i/UDPWHlwAk7Uoofi9dEPwSq0qZOZLYI9N
BMwN1cSyfE35qoeK6nnGz7sPfXecdLn3IKeqZI40+HRWnBuB+7zFdwQXMv4AVvCnMV0CCrf5
LKR4bQZIhDsHcBysCQVPvhZg/XUvNWRz8NkjnN+yXVwRE1aCOt8esJTbBE2LBC+siaqcyWYv
77L2/eWqTOTmWW3IrgMpoiZ7kSOIXid1anZ5fwsTWuTFtoFFTkrHV5qyZFfx3GT7ynCu3rM4
s5oUoDw02LC9ZPGuxI2AYhtlV43d13DSLhYQurYR2N59874kOvsAAAAAAAA=
--------------ms090603000300020704030202--

