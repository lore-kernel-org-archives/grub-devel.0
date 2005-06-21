Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DkaM5-0007Mu-CE
	for mharc-grub-devel@gnu.org; Tue, 21 Jun 2005 00:27:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DkaLu-0007Hz-UM
	for grub-devel@gnu.org; Tue, 21 Jun 2005 00:27:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DkaLp-0007Eo-UH
	for grub-devel@gnu.org; Tue, 21 Jun 2005 00:27:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DkaLn-0007CE-S9
	for grub-devel@gnu.org; Tue, 21 Jun 2005 00:27:03 -0400
Received: from [209.86.89.65] (helo=smtpauth05.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DkaGI-0007iM-FT
	for grub-devel@gnu.org; Tue, 21 Jun 2005 00:21:23 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth05.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DkaDU-0002FC-Ux
	for grub-devel@gnu.org; Tue, 21 Jun 2005 00:18:29 -0400
Mime-Version: 1.0 (Apple Message framework v622)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <2d5a560e06481e7a00c3495609cc49c9@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-4--713610466
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 20 Jun 2005 23:18:30 -0500
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79c665f4c5e699806741a96253f63e39ba350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Apple partition map bug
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
X-List-Received-Date: Tue, 21 Jun 2005 04:27:13 -0000


--Apple-Mail-4--713610466
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

Attached is the first 4 sectors of the Ubuntu PowerPC Hoary CD. It has 
2 partition map entries, including the partition map itself. GRUB2 
lists 8 partitions. Anybody want to take a look? It could be written to 
a floppy or zip or CD I guess... If nobody gets to it I will try to 
debug later.

-Hollis

--Apple-Mail-4--713610466
Content-Transfer-Encoding: base64
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="ubuntu_powerpc_hoary"
Content-Disposition: attachment;
	filename=ubuntu_powerpc_hoary

RVICAAATfEgAAQABoJcMCJCYDAj4mAwIYJkMCOiZDAhgmgwIGIIMCICCDAjwggwIgIMMCPiDDAh4
hAwIyIQMCBCFDAhghQwIuIUMCBCGDAiYhgwI6IYMCDCHDAiAhwwI0IcMCCCIDAhwiAwIwIgMCBCJ
DAiwiQwI+IkMCEiKDAigigwI+IoMCEiLDAigiwwI+IsMCEiMDAigjAwI+IwMCMCNDAgYjgwIeI4M
CNiODAg4jwwIkI8MCPCPDAhQkAwIsJAMCBCRDAhwkQwIyJEMCCiSDAiIkgwI6JIMCEiTDAigkwwI
AJQMCGCUDAjAlAwIIJUMCICVDAjYlQwIOJYMCNhKDgg4Sw4IkEsOCPBLDghQTA4IsEwOCBBNDghw
TQ4I0E0OCDBODgiITg4I6E4OCEhPDgioTw4ICFAOCGhQDgjIUA4IIFEOCIBRDgjgUQ4IQFIOCKBS
DggAUw4IYFMOCLhTDggYVA4IeFQOCNhUDgg4VQ4ImFUOCPhVDghQVg4IsFYOCBBXDghwVw4IyFcO
CChYDgiIWA4I6FgOCEBZDgigWQ4IAFoOCGBaDgigGA8IABkPCGAZDwjAGQ8IIBoP////D////w8I
wL8xCIhODf///w3///8NCBhfDQgIYA3///8N////DQiAYQ0I+GEN////Df///w0IYGMNCJiQVapQ
TQ0IAAAAAgAAAAEAAAACQXBwbGUAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABBcHBsZV9wYXJ0
aXRpb25fbWFwAAAAAAAAAAAAAAAAAAAAAAAAAAACAAAAMyh2DQjIeA0IMHUNCMB5DQjAeg0IsHUN
CCi+DQgYvw0I8MANCNjBDQg4ww0IcNsNCODbDQhg3A0ISN0NCCCKMAiYijAIGIswCAiMMAjohzAI
wIgwCNjUMAjI1TAIsPgwCJj5MAgI+jAIiAYxCMj1MAjo9DAIWPUwCFAqDQiIaA8I+GcPCGhnDwhI
ag8IsGkPCBhpDwgAbA8IcGsPCOBqDwiwbQ8IIG0PCJBsDwhgbw8I0G4PCEBuDwgQcQ8IgHAPCPBv
DwjYcg8IQHIPCKBxDwgISBAIcEcQCNhGEAjQSRAIOEkQCKBIEAiYSxAIAEsQCGhKEAhQTRAIwEwQ
CDBMEAgATxAIcE4QCOBNEAi4UBAIKFAQCJBPEAhoUhAI2FEQCEhREAgYVBAIiFMQCPhSEAjIVRAI
OFUQCKhUEAjQ/wwIQP8MCLD+DAiAAQ0I8AANCGAADQgwAw0IoAINCBACDQjwBA0IWAQNCMADDQio
Bg0IGAYNCIgFDQhYCA0IyAcNCDgHDQgYCg0IgAkNCOgIDQjgCw0ISAsNCLAKDQioDQ0IEA0NCFBN
DQgAAAACAAAAEAATfDhVYnVudHUgNS4wNCBwcGMAAAAAAAAAAAAAAAAAAAAAAEFwcGxlX0hGUwAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAATfDgAAAAzyBgNCDAYDQiIHQ0IoBcNCBAXDQhIHw0I
sB4NCBgeDQgQIQ0IeCANCOAfDQjIIg0IOCINCKghDQiIJA0I8CMNCFgjDQhAJg0IsCUNCCAlDQjQ
Jg0IcCcNCAAnDQhAKA0IGCkNCOgpDQiIKQ0IMBoxCBgjMQjoKDEI0CkxCEgqMQgwKzEIECwxCKgr
MQjwLDEI6C0xCOguMQiQqg0IMKkNCLCpDQj4qg0IaKsNCAANMQi4CjEIaA4xCDAHDgi4Bg4IQAQO
CDgFDgggCA4ImAgOCCgJDgiwCQ4IKAoOCJgKDggICw4IeAsOCPgLDgiADA4IAA0OCHgNDgiwBw4I
YA4OCFgPDghIEA4IwBAOCPgBDghoAg4I2AIOCFADDgg4Bg4I6D0xCNg+MQhYPzEIyD8xCLBAMQg4
QDEIMEExCDjhMAgQ4zAIkOsNCIDsDQjw7A0IWO0NCEDuDQi46Q0IEB4xCBAfMQjYSzEIiGkxCNhr
MQj4uzEISLsxCJi6MQjouTEIOLkxCIi4MQgoVA0I6FINCNhPDQgYVw0IkFQNCEBQDQhQUw0IuFAN
CPBUDQhIWg0IyFkNCFBZDQjAWg0IgFcNCJhRDQgwUQ0ICFINCPBXDQioVg0IyFUNCGBVDQg4Vg0I
gFINCGhYDQjAUw0I4FgNCJBfDQjoYw0IYGQNCNBkDQiwbA0IuGgNCBhpDQh4aQ0IOGUNCKhlDQgY
Zg0IiGYNCPhmDQjwaQ0IYGoNCNhqDQhAaw0IGG0NCEBsDQhoZw0IyGsNCJBtDQjgZw0ISGgNCKie
DQgYnw0IkJ8NCAigDQhoow0I2KQNCFikDQjwmA0I6JcNCGiZDQjomQ0IgKANCCidDQionQ0IIJ4N
CGiaDQjgmg0IUJsNCMCbDQiAoQ0I+KENCBChDQhwog0I6KINCOijDQhYpQ0IMJwNCLCcDQhIew0I
+IENCHCCDQjYgg0IUIMNCBCLDQgwhA0IwIMNCKiEDQgghQ0IIHwNCLB7DQiQfA0ImIUNCACMDQgA
fQ0ICIYNCHCGDQjghg0ISHkNCEB6DQiQjA0IcH0NCOh9DQiAiw0IaIcNCGB+DQi4fw0IyH4NCEB/
DQjohw0IYIgNCNCIDQioiQ0IGIoNCDiJDQg4gA0IGIENCKiADQiIgQ0IkIoNCDi9DQiwvQ0IoL4N
CJC/DQgIwA0IeMANCHDUDQj40w0IGMQNCPDMDQiAzA0IENINCADRDQh40A0I+M8NCIDRDQg=

--Apple-Mail-4--713610466--



